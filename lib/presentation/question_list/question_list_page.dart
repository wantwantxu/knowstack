import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/models/navigation_args.dart';
import '../../application/providers/question_providers.dart';
import '../../application/providers/study_providers.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/question_repository.dart';
import '../widgets/async_value_view.dart';

class QuestionListPage extends ConsumerStatefulWidget {
  const QuestionListPage({super.key, required this.args});

  final QuestionListArgs args;

  @override
  ConsumerState<QuestionListPage> createState() => _QuestionListPageState();
}

class _QuestionListPageState extends ConsumerState<QuestionListPage> {
  final Set<int> _difficulties = {};
  String? _search;
  QuestionSort _sort = QuestionSort.defaultOrder;

  QuestionQuery get _query => widget.args.query.copyWith(
        difficulties:
            _difficulties.isEmpty ? null : Set<int>.from(_difficulties),
        search: _search,
        sort: _sort,
      );

  @override
  Widget build(BuildContext context) {
    final questions = ref.watch(questionListProvider(_query));
    final args = widget.args;

    return Scaffold(
      appBar: AppBar(
        title: Text(args.title),
        bottom: args.subtitle == null
            ? null
            : PreferredSize(
                preferredSize: const Size.fromHeight(20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 8),
                    child: Text(
                      args.subtitle!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
              ),
      ),
      body: Column(
        children: [
          _ListFilterBar(
            difficulties: _difficulties,
            sort: _sort,
            search: _search,
            onDifficultyToggled: (level) => setState(() {
              if (!_difficulties.remove(level)) _difficulties.add(level);
            }),
            onSortChanged: (sort) => setState(() => _sort = sort),
            onSearchSubmitted: (value) =>
                setState(() => _search = value.trim().isEmpty ? null : value.trim()),
          ),
          Expanded(
            child: AsyncValueView<List<Question>>(
              value: questions,
              builder: (items) {
                if (items.isEmpty) {
                  return const EmptyState(
                    icon: Icons.inbox_outlined,
                    title: '没有题目',
                    description: '换个筛选条件，或先导入题库',
                  );
                }
                return Column(
                  children: [
                    _PracticeBar(args: args, count: items.length, query: _query),
                    const Divider(height: 1),
                    Expanded(
                      child: ListView.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) =>
                            _QuestionTile(question: items[index]),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PracticeBar extends StatelessWidget {
  const _PracticeBar({
    required this.args,
    required this.count,
    required this.query,
  });

  final QuestionListArgs args;
  final int count;
  final QuestionQuery query;

  @override
  Widget build(BuildContext context) {
    final base = query.copyWith(limit: null, offset: null);
    final keepTypes = args.query.types != null;
    final recallQuery = keepTypes
        ? base
        : base.copyWith(
            types: const {QuestionType.recall, QuestionType.scenario},
          );
    final choiceQuery = keepTypes
        ? base
        : base.copyWith(
            types: const {
              QuestionType.single,
              QuestionType.multiple,
              QuestionType.judge,
            },
          );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          Text(
            '共 $count 题',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const Spacer(),
          OutlinedButton.icon(
            onPressed: () => context.push(
              '/practice',
              extra: PracticeRequest(
                mode: StudyMode.recall,
                title: args.title,
                query: recallQuery,
              ),
            ),
            icon: const Icon(Icons.auto_stories, size: 18),
            label: const Text('背题'),
          ),
          const SizedBox(width: 8),
          FilledButton.icon(
            onPressed: () => context.push(
              '/practice',
              extra: PracticeRequest(
                mode: StudyMode.choice,
                title: args.title,
                query: choiceQuery,
              ),
            ),
            icon: const Icon(Icons.quiz_outlined, size: 18),
            label: const Text('选择题'),
          ),
        ],
      ),
    );
  }
}

class _QuestionTile extends ConsumerWidget {
  const _QuestionTile({required this.question});

  final Question question;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final progress = ref.watch(questionProgressProvider(question.id)).value;

    return ListTile(
      title: Text(
        question.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          '${question.questionType.label} · 难度 ${question.difficulty}'
          ' · 高频 ${question.frequency}'
          '${question.knowledgePoint == null ? '' : ' · ${question.knowledgePoint}'}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (progress?.inWrongBook ?? false)
            Icon(Icons.error_outline, size: 18, color: theme.colorScheme.error),
          if (progress?.isFavorite ?? false)
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Icon(
                Icons.bookmark,
                size: 18,
                color: theme.colorScheme.primary,
              ),
            ),
          const Icon(Icons.chevron_right, size: 20),
        ],
      ),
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

class _ListFilterBar extends StatelessWidget {
  const _ListFilterBar({
    required this.difficulties,
    required this.sort,
    required this.search,
    required this.onDifficultyToggled,
    required this.onSortChanged,
    required this.onSearchSubmitted,
  });

  final Set<int> difficulties;
  final QuestionSort sort;
  final String? search;
  final ValueChanged<int> onDifficultyToggled;
  final ValueChanged<QuestionSort> onSortChanged;
  final ValueChanged<String> onSearchSubmitted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLowest,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: '在当前范围内搜索题目',
                    prefixIcon: Icon(Icons.search, size: 18),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                  onSubmitted: onSearchSubmitted,
                ),
              ),
              PopupMenuButton<QuestionSort>(
                icon: const Icon(Icons.sort, size: 20),
                onSelected: onSortChanged,
                itemBuilder: (context) => [
                  for (final entry in _sortOptions)
                    PopupMenuItem(
                      value: entry.$1,
                      child: Text(
                        entry.$2,
                        style: TextStyle(
                          fontWeight: sort == entry.$1 ? FontWeight.w700 : null,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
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

  static const List<(QuestionSort, String)> _sortOptions = [
    (QuestionSort.defaultOrder, '默认顺序'),
    (QuestionSort.random, '随机'),
    (QuestionSort.frequencyDesc, '高频优先'),
    (QuestionSort.difficultyAsc, '由易到难'),
    (QuestionSort.difficultyDesc, '由难到易'),
  ];
}
