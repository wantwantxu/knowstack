import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/models/navigation_args.dart';
import '../../application/providers/study_providers.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/study.dart';
import '../../domain/repositories/question_repository.dart';
import '../widgets/async_value_view.dart';
import '../widgets/common_widgets.dart';
import '../widgets/tech_widgets.dart';

class StudyCenterPage extends ConsumerWidget {
  const StudyCenterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsProvider);
    final sessions = ref.watch(recentSessionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('学习中心'),
        actions: const [ThemeModeToggle()],
      ),
      body: TechCanvas(
        child: AsyncValueView<StudyStats>(
        value: stats,
        builder: (data) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(statsProvider);
            ref.invalidate(recentSessionsProvider);
          },
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              const SectionHeader(title: '复习与巩固'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.65,
                  children: [
                    StatTile(
                      label: '今日待复习',
                      value: '${data.dueCount}',
                      icon: Icons.event_repeat,
                      onTap: () => context.push(
                        '/questions',
                        extra: const QuestionListArgs(
                          title: '今日待复习',
                          query: QuestionQuery(onlyDue: true),
                        ),
                      ),
                    ),
                    StatTile(
                      label: '错题本',
                      value: '${data.wrongCount}',
                      icon: Icons.error_outline,
                      onTap: () => context.push(
                        '/questions',
                        extra: const QuestionListArgs(
                          title: '错题本',
                          query: QuestionQuery(onlyWrong: true),
                        ),
                      ),
                    ),
                    StatTile(
                      label: '收藏夹',
                      value: '${data.favoriteCount}',
                      icon: Icons.bookmark_border,
                      onTap: () => context.push(
                        '/questions',
                        extra: const QuestionListArgs(
                          title: '收藏夹',
                          query: QuestionQuery(onlyFavorite: true),
                        ),
                      ),
                    ),
                    StatTile(
                      label: '已掌握',
                      value: '${data.masteredQuestions}',
                      icon: Icons.verified_outlined,
                    ),
                  ],
                ),
              ),
              const SectionHeader(title: '模拟考试'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _PracticeEntry(
                  icon: Icons.assignment_outlined,
                  title: '模拟考试中心',
                  subtitle: 'PMP / 软考高项 / Java 面试，自定义题量时长并生成分析报告',
                  onTap: () => context.push('/exam/setup'),
                ),
              ),
              const SizedBox(height: 8),
              const SectionHeader(title: '专项练习'),
              _SpecialPracticeList(),
              const SectionHeader(title: '学习统计'),
              _StatsCard(stats: data),
              const SectionHeader(title: '最近练习'),
              AsyncValueView<List<StudySession>>(
                value: sessions,
                loading: const SizedBox(height: 60),
                builder: (items) {
                  if (items.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Text('还没有练习记录'),
                    );
                  }
                  return Column(
                    children: [
                      for (final session in items)
                        ListTile(
                          dense: true,
                          leading: const Icon(Icons.history, size: 20),
                          title: Text(session.title),
                          subtitle: Text(
                            '${session.mode.label} · '
                            '${session.totalQuestions} 题'
                            '${session.totalQuestions == 0 ? '' : ' · 正确 ${session.correctCount}'}',
                          ),
                          trailing: Text(
                            _formatDate(session.startedAt),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

class _SpecialPracticeList extends StatelessWidget {
  const _SpecialPracticeList();

  static const _recallTypes = {QuestionType.recall, QuestionType.scenario};
  static const _choiceTypes = {
    QuestionType.single,
    QuestionType.multiple,
    QuestionType.judge,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _PracticeEntry(
            icon: Icons.shuffle,
            title: '随机背题',
            subtitle: '随机抽取 20 道简答与场景题',
            onTap: () => context.push(
              '/practice',
              extra: const PracticeRequest(
                mode: StudyMode.recall,
                title: '随机背题',
                query: QuestionQuery(
                  types: _recallTypes,
                  sort: QuestionSort.random,
                  limit: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          _PracticeEntry(
            icon: Icons.quiz_outlined,
            title: '随机选择题',
            subtitle: '随机抽取 20 道单选、多选与判断题',
            onTap: () => context.push(
              '/practice',
              extra: const PracticeRequest(
                mode: StudyMode.choice,
                title: '随机选择题',
                query: QuestionQuery(
                  types: _choiceTypes,
                  sort: QuestionSort.random,
                  limit: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          _PracticeEntry(
            icon: Icons.trending_up,
            title: '高频选择题专项',
            subtitle: '按面试高频度排序，先练最常考的',
            onTap: () => context.push(
              '/practice',
              extra: const PracticeRequest(
                mode: StudyMode.choice,
                title: '高频选择题专项',
                query: QuestionQuery(
                  types: _choiceTypes,
                  sort: QuestionSort.frequencyDesc,
                  limit: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          _PracticeEntry(
            icon: Icons.error_outline,
            title: '错题专项',
            subtitle: '只练错题本里的选择题',
            onTap: () => context.push(
              '/practice',
              extra: const PracticeRequest(
                mode: StudyMode.choice,
                title: '错题专项',
                query: QuestionQuery(types: _choiceTypes, onlyWrong: true),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PracticeEntry extends StatelessWidget {
  const _PracticeEntry({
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
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          foregroundColor: theme.colorScheme.onPrimaryContainer,
          child: Icon(icon, size: 20),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.stats});

  final StudyStats stats;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '题库总量 ${stats.totalQuestions} 题，'
                '已学习 ${stats.studiedQuestions} 题',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              ProgressBarTile(
                label: '总体学习进度',
                value: stats.studiedQuestions,
                total: stats.totalQuestions,
              ),
              const SizedBox(height: 8),
              Text(
                '累计学习时长 ${_formatDuration(stats.totalSeconds)} · '
                '连续学习 ${stats.streakDays} 天',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _formatDate(DateTime date) =>
    '${date.month}/${date.day} ${date.hour.toString().padLeft(2, '0')}:'
    '${date.minute.toString().padLeft(2, '0')}';

String _formatDuration(int seconds) {
  if (seconds < 60) return '$seconds 秒';
  final minutes = seconds ~/ 60;
  if (minutes < 60) return '$minutes 分钟';
  return '${minutes ~/ 60} 小时 ${minutes % 60} 分';
}
