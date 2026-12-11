import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers/core_providers.dart';
import '../../application/providers/question_providers.dart';
import '../../application/providers/settings_provider.dart';
import '../../application/providers/study_providers.dart';
import '../../domain/repositories/question_repository.dart';
import '../../domain/services/question_bank_importer.dart';
import '../widgets/async_value_view.dart';
import '../widgets/common_widgets.dart';

class QuestionBankManagePage extends ConsumerStatefulWidget {
  const QuestionBankManagePage({super.key});

  @override
  ConsumerState<QuestionBankManagePage> createState() =>
      _QuestionBankManagePageState();
}

class _QuestionBankManagePageState
    extends ConsumerState<QuestionBankManagePage> {
  late final TextEditingController _urlController;
  bool _busy = false;
  ImportResult? _result;

  @override
  void initState() {
    super.initState();
    _urlController = TextEditingController(
      text: ref.read(settingsProvider).remoteManifestUrl,
    );
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final packs = ref.watch(importedPacksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('题库管理')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const SectionHeader(
            title: '已导入题包',
            subtitle: '内置题库按 version 增量更新，用户导入的题包整包替换',
          ),
          AsyncValueView<List<ImportedPack>>(
            value: packs,
            loading: const SizedBox(height: 60),
            builder: (items) {
              if (items.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text('尚未导入任何题包'),
                );
              }
              return Column(
                children: [
                  for (final pack in items)
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.inventory_2_outlined, size: 20),
                      title: Text(pack.packId),
                      subtitle: Text(
                        'v${pack.version} · ${pack.questionCount} 题',
                      ),
                      trailing: Text(
                        '${pack.importedAt.year}-${pack.importedAt.month.toString().padLeft(2, '0')}-${pack.importedAt.day.toString().padLeft(2, '0')}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                ],
              );
            },
          ),
          const SectionHeader(title: '导入与更新'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.refresh),
                  title: const Text('重新检查内置题库'),
                  subtitle: const Text('对比 manifest 版本，只导入有更新的题包'),
                  enabled: !_busy,
                  onTap: _busy ? null : _importBundled,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.cleaning_services_outlined,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  title: const Text('强制重导内置题库'),
                  subtitle: const Text('清空版本记录并整包重导，用于去重后立刻生效'),
                  enabled: !_busy,
                  onTap: _busy ? null : _forceImportBundled,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.file_open_outlined),
                  title: const Text('从 JSON 文件导入'),
                  subtitle: const Text('选择符合题库规范的题包文件'),
                  enabled: !_busy,
                  onTap: _busy ? null : _importFromFile,
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '远程题库更新',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _urlController,
                        decoration: const InputDecoration(
                          hintText: 'https://example.com/question_bank/manifest.json',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton.tonal(
                          onPressed: _busy ? null : _updateFromRemote,
                          child: const Text('检查更新'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (_busy)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            ),
          if (_result != null) _ResultCard(result: _result!),
        ],
      ),
    );
  }

  Future<void> _importBundled() async {
    await _run(() => ref.read(importerProvider).importBundled());
  }

  Future<void> _forceImportBundled() async {
    await _run(() => ref.read(importerProvider).importBundled(force: true));
  }

  Future<void> _importFromFile() async {
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    final content = utf8.decode(bytes);
    await _run(
      () => ref
          .read(importerProvider)
          .importFromJson(content, sourceLabel: picked.name),
    );
  }

  Future<void> _updateFromRemote() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) {
      setState(() {
        _result = const ImportResult(errors: ['请先填写远程 manifest 地址']);
      });
      return;
    }
    await ref.read(settingsProvider.notifier).setRemoteManifestUrl(url);
    await _run(() => ref.read(importerProvider).updateFromRemote(url));
  }

  Future<void> _run(Future<ImportResult> Function() action) async {
    setState(() {
      _busy = true;
      _result = null;
    });
    final result = await action();
    if (!mounted) return;
    setState(() {
      _busy = false;
      _result = result;
    });
    ref.invalidate(importedPacksProvider);
    ref.invalidate(categoriesProvider);
    ref.invalidate(categoryCountsProvider);
    ref.invalidate(subCategoryCountsProvider);
    ref.invalidate(statsProvider);
    ref.invalidate(questionListProvider);
    ref.invalidate(recommendedQuestionsProvider);
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result});

  final ImportResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = result.hasErrors
        ? theme.colorScheme.errorContainer
        : theme.colorScheme.primaryContainer;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Card(
        color: color,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                result.hasErrors ? '导入存在问题' : '导入完成',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text('新增题目 ${result.importedQuestions} 道'),
              if (result.importedPacks.isNotEmpty)
                Text('已导入题包：${result.importedPacks.join('、')}'),
              if (result.skippedPacks.isNotEmpty)
                Text('无更新的题包：${result.skippedPacks.join('、')}'),
              if (result.errors.isNotEmpty) ...[
                const SizedBox(height: 8),
                for (final error in result.errors.take(10))
                  Text('· $error', style: theme.textTheme.bodySmall),
              ],
              if (result.warnings.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text('警告 ${result.warnings.length} 条', style: theme.textTheme.bodySmall),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
