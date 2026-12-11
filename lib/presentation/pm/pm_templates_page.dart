import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers/core_providers.dart';
import '../../application/providers/template_providers.dart';
import '../../domain/entities/pm_template.dart';
import '../widgets/async_value_view.dart';
import '../widgets/markdown_view.dart';

/// 项目管理模板工具箱：内置模板可查看、复制、编辑、保存；保存的实例可再次编辑、导出与删除。
class PmTemplatesPage extends ConsumerStatefulWidget {
  const PmTemplatesPage({super.key});

  @override
  ConsumerState<PmTemplatesPage> createState() => _PmTemplatesPageState();
}

class _PmTemplatesPageState extends ConsumerState<PmTemplatesPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('项目管理模板工具箱'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '内置模板', icon: Icon(Icons.library_books_outlined, size: 18)),
            Tab(text: '我的模板', icon: Icon(Icons.folder_shared_outlined, size: 18)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _BuiltInList(onOpen: (template) => _openBuiltIn(template)),
          _SavedList(
            onOpen: (saved) => _openSaved(saved),
            onCreate: () => _openEditor(
              title: '新建模板',
              templateId: 'custom',
              content: '# 自定义模板\n\n在此填写模板内容。\n',
              savedId: 0,
            ),
          ),
        ],
      ),
    );
  }

  void _openBuiltIn(PmTemplate template) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => _TemplatePreviewPage(
          name: template.name,
          description: template.description,
          content: template.content,
          onUse: () {
            Navigator.of(context).pop();
            _openEditor(
              title: template.name,
              templateId: template.id,
              content: template.content,
              savedId: 0,
            );
          },
        ),
      ),
    );
  }

  void _openSaved(SavedTemplate saved) {
    _openEditor(
      title: saved.title,
      templateId: saved.templateId,
      content: saved.content,
      savedId: saved.id,
    );
  }

  void _openEditor({
    required String title,
    required String templateId,
    required String content,
    required int savedId,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => _TemplateEditorPage(
          initialTitle: title,
          templateId: templateId,
          initialContent: content,
          savedId: savedId,
          onSaved: () => ref.invalidate(savedTemplatesProvider),
        ),
      ),
    );
  }
}

class _BuiltInList extends StatelessWidget {
  const _BuiltInList({required this.onOpen});

  final ValueChanged<PmTemplate> onOpen;

  @override
  Widget build(BuildContext context) {
    final grouped = <TemplateCategory, List<PmTemplate>>{};
    for (final template in builtInTemplates) {
      grouped.putIfAbsent(template.category, () => []).add(template);
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            '内置模板为通用文档骨架，点击「使用此模板」可复制一份进行编辑并保存到「我的模板」。',
            style: TextStyle(fontSize: 13),
          ),
        ),
        for (final entry in grouped.entries) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              entry.key.label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          for (final template in entry.value)
            ListTile(
              leading: CircleAvatar(
                backgroundColor:
                    Theme.of(context).colorScheme.primaryContainer,
                child: const Icon(Icons.description_outlined, size: 20),
              ),
              title: Text(template.name),
              subtitle: Text(
                template.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => onOpen(template),
            ),
        ],
      ],
    );
  }
}

class _SavedList extends ConsumerWidget {
  const _SavedList({required this.onOpen, required this.onCreate});

  final ValueChanged<SavedTemplate> onOpen;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(savedTemplatesProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: onCreate,
        tooltip: '新建模板',
        child: const Icon(Icons.add),
      ),
      body: AsyncValueView<List<SavedTemplate>>(
        value: saved,
        builder: (items) {
          if (items.isEmpty) {
            return EmptyState(
              icon: Icons.folder_open_outlined,
              title: '还没有保存的模板',
              description: '从「内置模板」复制一份，或新建自定义模板',
              action: FilledButton(
                onPressed: onCreate,
                child: const Text('新建模板'),
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(savedTemplatesProvider),
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  leading: const Icon(Icons.note_outlined, size: 22),
                  title: Text(item.title),
                  subtitle: Text(
                    '更新于 ${item.updatedAt.month}/${item.updatedAt.day} '
                    '${item.updatedAt.hour.toString().padLeft(2, '0')}:'
                    '${item.updatedAt.minute.toString().padLeft(2, '0')}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => onOpen(item),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// 内置模板预览页：查看 + 复制 + 使用。
class _TemplatePreviewPage extends StatelessWidget {
  const _TemplatePreviewPage({
    required this.name,
    required this.description,
    required this.content,
    required this.onUse,
  });

  final String name;
  final String description;
  final String content;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        actions: [
          IconButton(
            tooltip: '复制全文',
            icon: const Icon(Icons.copy_all_outlined),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: content));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('已复制到剪贴板')),
                );
              }
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(description, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: MarkdownView(data: content, selectable: true),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: onUse,
            icon: const Icon(Icons.edit_outlined),
            label: const Text('使用此模板（复制到我的模板）'),
          ),
        ),
      ),
    );
  }
}

/// 模板编辑页：编辑、保存、复制、导出为 .md 文件。
class _TemplateEditorPage extends ConsumerStatefulWidget {
  const _TemplateEditorPage({
    required this.initialTitle,
    required this.templateId,
    required this.initialContent,
    required this.savedId,
    required this.onSaved,
  });

  final String initialTitle;
  final String templateId;
  final String initialContent;
  final int savedId;
  final VoidCallback onSaved;

  @override
  ConsumerState<_TemplateEditorPage> createState() => _TemplateEditorPageState();
}

class _TemplateEditorPageState extends ConsumerState<_TemplateEditorPage> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  bool _preview = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
    _contentController = TextEditingController(text: widget.initialContent);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请填写模板标题')),
      );
      return;
    }
    setState(() => _saving = true);
    try {
      final id = await ref.read(templateRepositoryProvider).save(
            SavedTemplate(
              id: widget.savedId,
              templateId: widget.templateId,
              title: title,
              content: _contentController.text,
              updatedAt: DateTime.now(),
            ),
          );
      widget.onSaved();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('已保存${id == 0 ? '' : '（编号 $id）'}')),
        );
        // 新建场景：切换到可继续编辑的已保存实例。
        if (widget.savedId == 0) {
          Navigator.of(context).pop();
        }
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: _contentController.text));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('已复制到剪贴板')),
      );
    }
  }

  Future<void> _export() async {
    final title = _titleController.text.trim().isEmpty
        ? 'template'
        : _titleController.text.trim();
    final safeName = title.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    try {
      final location = await FilePicker.saveFile(
        dialogTitle: '导出模板',
        fileName: '$safeName.md',
        mimeType: 'text/markdown',
        bytes: Uint8List.fromList(utf8.encode(_contentController.text)),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              location == null ? '已取消导出' : '已导出到：${location.toFilePath()}',
            ),
          ),
        );
      }
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('导出失败：$error，请使用「复制全文」')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_preview ? '预览' : '编辑模板'),
        actions: [
          IconButton(
            tooltip: _preview ? '返回编辑' : '预览',
            icon: Icon(_preview ? Icons.edit_outlined : Icons.visibility_outlined),
            onPressed: () => setState(() => _preview = !_preview),
          ),
          IconButton(
            tooltip: '导出为 Markdown 文件',
            icon: const Icon(Icons.ios_share_outlined),
            onPressed: _export,
          ),
          IconButton(
            tooltip: '复制全文',
            icon: const Icon(Icons.copy_all_outlined),
            onPressed: _copy,
          ),
          IconButton(
            tooltip: '保存',
            icon: const Icon(Icons.save_outlined),
            onPressed: _saving ? null : _save,
          ),
        ],
      ),
      body: _preview
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: MarkdownView(
                      data: _contentController.text,
                      selectable: true,
                    ),
                  ),
                ),
              ],
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: '模板标题',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: TextField(
                      controller: _contentController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 13,
                        height: 1.5,
                      ),
                      decoration: const InputDecoration(
                        hintText: '支持 Markdown 格式',
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: _saving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save_outlined),
            label: Text(_saving ? '保存中…' : '保存到我的模板'),
          ),
        ),
      ),
    );
  }
}
