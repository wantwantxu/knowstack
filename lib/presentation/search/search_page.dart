import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/models/navigation_args.dart';
import '../../application/providers/question_providers.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/question_repository.dart';
import '../widgets/async_value_view.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  String _keyword = '';
  String? _module;
  final Set<int> _difficulties = {};

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _keyword = value.trim());
    });
  }

  QuestionQuery get _query => QuestionQuery(
        search: _keyword.isEmpty ? null : _keyword,
        module: _module == null ? null : Module.values.byName(_module!),
        difficulties: _difficulties.isEmpty ? null : Set<int>.from(_difficulties),
        limit: 100,
      );

  @override
  Widget build(BuildContext context) {
    final query = _query;
    final results = ref.watch(questionListProvider(query));

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onChanged: _onChanged,
          decoration: const InputDecoration(
            hintText: '搜索题目、知识点、标签',
            border: InputBorder.none,
          ),
        ),
        actions: [
          IconButton(
            tooltip: '自定义练习',
            icon: const Icon(Icons.tune),
            onPressed: () => context.push('/practice/setup'),
          ),
        ],
      ),
      body: Column(
        children: [
          _FilterBar(
            module: _module,
            difficulties: _difficulties,
            onModuleChanged: (value) => setState(() => _module = value),
            onDifficultyToggled: (level) => setState(() {
              if (!_difficulties.remove(level)) _difficulties.add(level);
            }),
          ),
          Expanded(
            child: _keyword.isEmpty
                ? const EmptyState(
                    icon: Icons.search,
                    title: '搜索题库',
                    description: '输入关键词，例如 JVM、索引、线程池、进度压缩',
                  )
                : AsyncValueView<List<Question>>(
                    value: results,
                    builder: (items) {
                      if (items.isEmpty) {
                        return EmptyState(
                          icon: Icons.search_off,
                          title: '没有找到相关题目',
                          description: '关键词：$_keyword，可尝试调整筛选条件',
                        );
                      }
                      return ListView.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) =>
                            _ResultTile(question: items[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.module,
    required this.difficulties,
    required this.onModuleChanged,
    required this.onDifficultyToggled,
  });

  final String? module;
  final Set<int> difficulties;
  final ValueChanged<String?> onModuleChanged;
  final ValueChanged<int> onDifficultyToggled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLowest,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('全部模块'),
                  selected: module == null,
                  showCheckmark: false,
                  onSelected: (_) => onModuleChanged(null),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 6),
                for (final m in Module.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(m.label),
                      selected: module == m.name,
                      showCheckmark: false,
                      onSelected: (_) => onModuleChanged(
                        module == m.name ? null : m.name,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final level in kDifficultyLevels)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(level.difficultyLabel),
                      selected: difficulties.contains(level),
                      showCheckmark: false,
                      onSelected: (_) => onDifficultyToggled(level),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultTile extends StatelessWidget {
  const _ResultTile({required this.question});

  final Question question;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      title: Text(
        question.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          '${question.questionType.label} · ${question.difficulty.difficultyLabel}'
          ' · ${question.sourceName}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: () => context.push(
        '/practice',
        extra: PracticeRequest(
          mode: question.questionType.isChoice
              ? StudyMode.choice
              : StudyMode.recall,
          title: question.title,
          query: QuestionQuery(ids: [question.id]),
        ),
      ),
    );
  }
}
