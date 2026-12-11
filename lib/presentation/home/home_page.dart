import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/models/navigation_args.dart';
import '../../application/providers/question_providers.dart';
import '../../application/providers/settings_provider.dart';
import '../../application/providers/study_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/question.dart';
import '../../domain/entities/study.dart';
import '../../domain/repositories/question_repository.dart';
import '../widgets/async_value_view.dart';
import '../widgets/common_widgets.dart';
import '../widgets/tech_widgets.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsProvider);
    final settings = ref.watch(settingsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 26,
              height: 26,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(7),
                color: theme.colorScheme.primary.withValues(alpha: 0.12),
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.45),
                ),
              ),
              child: Icon(
                Icons.layers_rounded,
                size: 16,
                color: theme.colorScheme.primary,
              ),
            ),
            const Text('KnowStack'),
          ],
        ),
        actions: [
          const ThemeModeToggle(),
          IconButton(
            tooltip: '搜索题目',
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: TechCanvas(
        child: AsyncValueView<StudyStats>(
          value: stats,
          builder: (data) => RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(statsProvider);
              ref.invalidate(categoryCountsProvider);
              ref.invalidate(recommendedQuestionsProvider);
            },
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                _TodayGoalCard(stats: data, dailyGoal: settings.dailyGoal),
                const SizedBox(height: 8),
                _StatGrid(stats: data),
                const SizedBox(height: 12),
                _CustomPracticeCard(),
                const SectionHeader(title: '今日任务'),
                _TodayTasks(stats: data),
                const SectionHeader(
                  title: '技术学习进度',
                  subtitle: '已学习 / 题库总量',
                ),
                _ModuleProgress(module: Module.tech, stats: data),
                const SectionHeader(
                  title: '项目管理学习进度',
                  subtitle: '含 PMP 与软考高项',
                ),
                _ModuleProgress(module: Module.pm, stats: data, includePmp: true),
                const SectionHeader(title: '高频面试题推荐'),
                _RecommendedList(module: Module.tech),
                const SectionHeader(title: '项目管理实战案例推荐'),
                _ScenarioList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TodayGoalCard extends StatelessWidget {
  const _TodayGoalCard({required this.stats, required this.dailyGoal});

  final StudyStats stats;
  final int dailyGoal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ratio = dailyGoal == 0
        ? 0.0
        : (stats.todayStudied / dailyGoal).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TechPanel(
        accent: theme.colorScheme.primary,
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '今日学习目标',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppTheme.neon.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: AppTheme.neon.withValues(alpha: 0.40),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.bolt_rounded,
                          size: 14, color: AppTheme.neon),
                      const SizedBox(width: 4),
                      Text(
                        '连续 ${stats.streakDays} 天',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppTheme.neon,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${stats.todayStudied}',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                    color: theme.colorScheme.primary,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 6, left: 4),
                  child: Text(
                    '/ $dailyGoal 题',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  '今日用时 ${_formatDuration(stats.todaySeconds)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 10,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomPracticeCard extends StatelessWidget {
  const _CustomPracticeCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TechPanel(
        accent: theme.colorScheme.tertiary,
        onTap: () => context.push('/practice/setup'),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppTheme.neon.withValues(alpha: 0.12),
                border: Border.all(
                  color: AppTheme.neon.withValues(alpha: 0.45),
                ),
              ),
              child: Icon(Icons.tune_rounded,
                  color: AppTheme.neon, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '自定义练习',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '按板块 · 难度 · 关键词选题，只练你需要的',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward,
                color: theme.colorScheme.primary, size: 20),
          ],
        ),
      ),
    );
  }
}

class _StatGrid extends ConsumerWidget {
  const _StatGrid({required this.stats});

  final StudyStats stats;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.5,
        children: [
          StatTile(
            label: '今日待复习',
            value: '${stats.dueCount}',
            icon: Icons.event_repeat,
            onTap: () => context.push(
              '/questions',
              extra: QuestionListArgs(
                title: '今日待复习',
                query: const QuestionQuery(onlyDue: true),
              ),
            ),
          ),
          StatTile(
            label: '错题本',
            value: '${stats.wrongCount}',
            icon: Icons.error_outline,
            onTap: () => context.push(
              '/questions',
              extra: QuestionListArgs(
                title: '错题本',
                query: const QuestionQuery(onlyWrong: true),
              ),
            ),
          ),
          StatTile(
            label: '收藏夹',
            value: '${stats.favoriteCount}',
            icon: Icons.bookmark_border,
            onTap: () => context.push(
              '/questions',
              extra: QuestionListArgs(
                title: '收藏夹',
                query: const QuestionQuery(onlyFavorite: true),
              ),
            ),
          ),
          StatTile(
            label: '今日正确率',
            value: '${(stats.todayAccuracy * 100).round()}%',
            icon: Icons.check_circle_outline,
          ),
        ],
      ),
    );
  }
}

class _TodayTasks extends StatelessWidget {
  const _TodayTasks({required this.stats});

  final StudyStats stats;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _TaskTile(
            icon: Icons.auto_stories,
            title: '今日背题任务',
            subtitle: '已完成 ${stats.todayRecallCount} 题',
            onTap: () => context.push(
              '/practice',
              extra: const PracticeRequest(
                mode: StudyMode.recall,
                title: '今日背题',
                query: QuestionQuery(
                  types: {QuestionType.recall, QuestionType.scenario},
                  limit: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          _TaskTile(
            icon: Icons.quiz_outlined,
            title: '今日选择题任务',
            subtitle: '已完成 ${stats.todayChoiceCount} 题',
            onTap: () => context.push(
              '/practice',
              extra: const PracticeRequest(
                mode: StudyMode.choice,
                title: '今日选择题',
                query: QuestionQuery(
                  types: {
                    QuestionType.single,
                    QuestionType.multiple,
                    QuestionType.judge,
                  },
                  limit: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          _TaskTile(
            icon: Icons.assignment_outlined,
            title: '模拟考试',
            subtitle: '限时测验，交卷生成分析报告',
            onTap: () => context.push('/exam/setup'),
          ),
        ],
      ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  const _TaskTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TechPanel(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: theme.colorScheme.primary.withValues(alpha: 0.14),
            border: Border.all(
              color: theme.colorScheme.primary.withValues(alpha: 0.35),
            ),
          ),
          child: Icon(icon, size: 20, color: theme.colorScheme.primary),
        ),
        title: Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.chevron_right, color: theme.colorScheme.primary),
      ),
    );
  }
}

class _ModuleProgress extends ConsumerWidget {
  const _ModuleProgress({
    required this.module,
    required this.stats,
    this.includePmp = false,
  });

  final Module module;
  final StudyStats stats;
  final bool includePmp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    return AsyncValueView(
      value: categories,
      loading: const SizedBox.shrink(),
      builder: (all) {
        final tops = all
            .where((c) => c.parentId == null && _matches(c.module))
            .toList()
          ..sort((a, b) => a.order.compareTo(b.order));
        if (tops.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('暂无题库数据'),
          );
        }
        return Column(
          children: [
            for (final category in tops)
              ProgressBarTile(
                label: category.name,
                value: stats.categoryStudied[category.id] ?? 0,
                total: stats.categoryTotal[category.id] ?? 0,
                onTap: () => context.push(
                  '/questions',
                  extra: QuestionListArgs(
                    title: category.name,
                    query: QuestionQuery(categoryId: category.id),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  bool _matches(Module value) {
    if (value == module) return true;
    if (!includePmp) return false;
    return value == Module.pmp || value == Module.ruankao;
  }
}

class _RecommendedList extends ConsumerWidget {
  const _RecommendedList({required this.module});

  final Module module;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions = ref.watch(recommendedQuestionsProvider(module));
    return AsyncValueView<List<Question>>(
      value: questions,
      loading: const SizedBox(height: 80),
      builder: (items) {
        if (items.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('暂无题库数据'),
          );
        }
        return Column(
          children: [
            for (final question in items.take(5))
              _QuestionRow(question: question),
          ],
        );
      },
    );
  }
}

class _ScenarioList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions = ref.watch(
      questionListProvider(
        const QuestionQuery(
          module: Module.pm,
          types: {QuestionType.scenario},
          limit: 5,
        ),
      ),
    );
    return AsyncValueView<List<Question>>(
      value: questions,
      loading: const SizedBox(height: 80),
      builder: (items) {
        if (items.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('暂无场景题'),
          );
        }
        return Column(
          children: [for (final question in items) _QuestionRow(question: question)],
        );
      },
    );
  }
}

class _QuestionRow extends StatelessWidget {
  const _QuestionRow({required this.question});

  final Question question;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      title: Text(
        question.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodyMedium,
      ),
      subtitle: Text(
        '${question.questionType.label} · 高频 ${question.frequency}'
        '${question.knowledgePoint == null ? '' : ' · ${question.knowledgePoint}'}',
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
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

String _formatDuration(int seconds) {
  if (seconds < 60) return '$seconds 秒';
  final minutes = seconds ~/ 60;
  if (minutes < 60) return '$minutes 分钟';
  return '${minutes ~/ 60} 小时 ${minutes % 60} 分';
}
