import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers/settings_provider.dart';
import '../../application/providers/study_providers.dart';
import '../../domain/entities/study.dart';
import '../widgets/async_value_view.dart';
import '../widgets/common_widgets.dart';
import '../widgets/tech_widgets.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsProvider);
    final settings = ref.watch(settingsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('我的'),
        actions: const [ThemeModeToggle()],
      ),
      body: TechCanvas(
        child: AsyncValueView<StudyStats>(
          value: stats,
          builder: (data) => ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              const SectionHeader(title: '学习数据'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TechPanel(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _Metric(
                              label: '题库总量',
                              value: '${data.totalQuestions}',
                            ),
                          ),
                          Expanded(
                            child: _Metric(
                              label: '已学习',
                              value: '${data.studiedQuestions}',
                            ),
                          ),
                          Expanded(
                            child: _Metric(
                              label: '已掌握',
                              value: '${data.masteredQuestions}',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _Metric(
                              label: '错题',
                              value: '${data.wrongCount}',
                            ),
                          ),
                          Expanded(
                            child: _Metric(
                              label: '收藏',
                              value: '${data.favoriteCount}',
                            ),
                          ),
                          Expanded(
                            child: _Metric(
                              label: '连续天数',
                              value: '${data.streakDays}',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SectionHeader(title: '外观主题'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TechPanel(
                  accent: theme.colorScheme.tertiary,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '明亮 / 暗色切换',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '科技风高对比配色，青绿主色 × 琥珀强调色',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const ThemeModeSegment(),
                    ],
                  ),
                ),
              ),
              const SectionHeader(title: '设置'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TechPanel(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.flag_outlined),
                        title: const Text('每日学习目标'),
                        trailing: Text(
                          '${settings.dailyGoal} 题',
                          style: TextStyle(
                            color: theme.colorScheme.tertiary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        onTap: () =>
                            _editDailyGoal(context, ref, settings.dailyGoal),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.storage_outlined),
                        title: const Text('题库管理'),
                        subtitle: const Text('导入 JSON 题包、增量更新'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.push('/import'),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.backup_outlined),
                        title: const Text('数据备份与恢复'),
                        subtitle: const Text('导出/恢复学习数据与题库'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.push('/backup'),
                      ),
                    ],
                  ),
                ),
              ),
              const SectionHeader(title: '关于'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TechPanel(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: const Text('KnowStack'),
                    subtitle: const Text('技术面试 · 项目管理 · PMP · 软考高项'),
                    onTap: () => showAboutDialog(
                      context: context,
                      applicationName: 'KnowStack',
                      applicationVersion: '1.0.0',
                      children: const [
                        Text(
                          '题库内容来源于公开资料整理与原创编写，AI 生成内容会明确标记，请自行核验。',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _editDailyGoal(
    BuildContext context,
    WidgetRef ref,
    int current,
  ) async {
    var value = current.toDouble();
    final result = await showDialog<int>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('每日学习目标'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${value.round()} 题 / 天'),
              Slider(
                value: value,
                min: 5,
                max: 100,
                divisions: 19,
                label: '${value.round()}',
                onChanged: (next) => setState(() => value = next),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(value.round()),
              child: const Text('保存'),
            ),
          ],
        ),
      ),
    );
    if (result != null) {
      await ref.read(settingsProvider.notifier).setDailyGoal(result);
    }
  }

}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
