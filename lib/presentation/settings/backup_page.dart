import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers/core_providers.dart';
import '../../application/providers/settings_provider.dart';
import '../../application/providers/study_providers.dart';
import '../../application/providers/template_providers.dart';
import '../../domain/services/data_backup.dart';
import '../widgets/common_widgets.dart';

/// 数据备份与恢复页：导出全量数据为 JSON，或从备份文件恢复。
class BackupPage extends ConsumerStatefulWidget {
  const BackupPage({super.key});

  @override
  ConsumerState<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends ConsumerState<BackupPage> {
  bool _busy = false;
  String? _message;
  bool _error = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('数据备份与恢复')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Card(
              color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.4),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  '备份文件包含题库、分类、学习进度、答题记录、考试记录、错题/收藏、'
                  '已保存的项目管理模板与个人设置。请妥善保管，避免泄露学习数据。',
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ),
          ),
          const SectionHeader(title: '导出备份'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.backup_outlined),
                    title: const Text('导出全部数据'),
                    subtitle: const Text('生成一个 .json 备份文件保存到本地'),
                    enabled: !_busy,
                    onTap: _busy ? null : _export,
                  ),
                ],
              ),
            ),
          ),
          const SectionHeader(title: '恢复数据'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.restore_outlined),
                    title: const Text('从备份文件恢复'),
                    subtitle: const Text('选择之前导出的 .json 备份文件'),
                    enabled: !_busy,
                    onTap: _busy ? null : _pickAndRestore,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.merge_type_outlined),
                    title: const Text('仅合并学习数据'),
                    subtitle: const Text('保留当前题库，只恢复进度/记录/模板（避免题库版本回退）'),
                    enabled: !_busy,
                    onTap: _busy ? null : () => _pickAndRestore(mergeOnly: true),
                  ),
                ],
              ),
            ),
          ),
          if (_busy)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            ),
          if (_message != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Card(
                color: _error
                    ? Theme.of(context).colorScheme.errorContainer
                    : Theme.of(context).colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(_message!),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _export() async {
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      final settings = ref.read(settingsProvider);
      final data = await ref.read(backupServiceProvider).exportData(
            settings: {
              'dailyGoal': settings.dailyGoal,
              'remoteManifestUrl': settings.remoteManifestUrl,
              'themeMode': settings.themeMode.name,
            },
          );
      final now = DateTime.now();
      final fileName = 'knowstack-backup-'
          '${now.year}${now.month.toString().padLeft(2, '0')}'
          '${now.day.toString().padLeft(2, '0')}.json';
      final location = await FilePicker.saveFile(
        dialogTitle: '导出数据备份',
        fileName: fileName,
        mimeType: 'application/json',
        bytes: Uint8List.fromList(utf8.encode(data.toJson())),
      );
      if (mounted) {
        setState(() {
          _busy = false;
          _message = location == null
              ? '已取消导出'
              : '已导出到 ${location.toFilePath()}（题库 ${data.questionCount} 题，'
                  '学习记录 ${data.recordCount} 条）';
          _error = false;
        });
      }
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _message = '导出失败：$error';
          _error = true;
        });
      }
    }
  }

  Future<void> _pickAndRestore({bool mergeOnly = false}) async {
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (picked == null) return;

    BackupData data;
    try {
      final bytes = await picked.readAsBytes();
      data = parseBackup(utf8.decode(bytes));
    } on BackupParseException catch (error) {
      if (mounted) {
        setState(() {
          _message = '备份文件无效：${error.message}';
          _error = true;
        });
      }
      return;
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _message = '读取备份文件失败：$error';
          _error = true;
        });
      }
      return;
    }

    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(mergeOnly ? '确认合并学习数据' : '确认恢复备份'),
        content: Text(
          '备份时间：${data.exportedAt}\n'
          '题库 ${data.questionCount} 题 · 进度 ${data.progressCount} 条 · '
          '记录 ${data.recordCount} 条\n\n'
          '${mergeOnly ? '将用备份中的学习数据覆盖当前数据，保留现有题库。' : '当前所有数据将被备份中的数据替换，此操作不可撤销！'}'
          '确定继续吗？',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('确定'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await ref.read(backupServiceProvider).restore(
            data,
            mode: mergeOnly ? 'merge' : 'replace',
          );
      // 恢复设置（仅完整恢复）。
      if (!mergeOnly) {
        final target = data.settings;
        final notifier = ref.read(settingsProvider.notifier);
        final daily = target['dailyGoal'];
        if (daily is int) await notifier.setDailyGoal(daily);
        final remote = target['remoteManifestUrl'];
        if (remote is String) await notifier.setRemoteManifestUrl(remote);
      }
      // 失效所有相关 provider 以刷新界面。
      ref.invalidate(statsProvider);
      ref.invalidate(recentSessionsProvider);
      ref.invalidate(questionProgressProvider);
      ref.invalidate(savedTemplatesProvider);
      if (mounted) {
        setState(() {
          _busy = false;
          _message = '恢复完成';
          _error = false;
        });
      }
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _message = '恢复失败：$error';
          _error = true;
        });
      }
    }
  }
}
