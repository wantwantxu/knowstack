import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/models/navigation_args.dart';
import '../../application/providers/question_providers.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/enums.dart';
import '../../domain/repositories/question_repository.dart';
import '../widgets/async_value_view.dart';
import '../widgets/common_widgets.dart';

class PmHomePage extends ConsumerWidget {
  const PmHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('项目管理')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(categoriesProvider);
          ref.invalidate(categoryCountsProvider);
        },
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const SectionHeader(
              title: '今日项目管理练习',
              subtitle: '以真实项目问题为核心，场景化训练',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _EntryTile(
                    icon: Icons.account_tree_outlined,
                    title: '项目管理知识体系',
                    subtitle: 'PMBOK 十大知识领域 + 敏捷',
                    onTap: () => _startPractice(
                      context,
                      title: '项目管理知识练习',
                      query: const QuestionQuery(module: Module.pm, limit: 20),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _EntryTile(
                    icon: Icons.badge_outlined,
                    title: 'PMP 专区',
                    subtitle: '情景判断题与计算题',
                    onTap: () => _startPractice(
                      context,
                      title: 'PMP 专项练习',
                      query: const QuestionQuery(module: Module.pmp, limit: 20),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _EntryTile(
                    icon: Icons.school_outlined,
                    title: '软考高项专区',
                    subtitle: '综合知识 / 案例分析 / 论文',
                    onTap: () => _startPractice(
                      context,
                      title: '软考高项练习',
                      query: const QuestionQuery(
                        module: Module.ruankao,
                        limit: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _EntryTile(
                    icon: Icons.workspaces_outline,
                    title: '项目实战场景',
                    subtitle: '真实项目背景下的决策训练',
                    onTap: () => context.push(
                      '/questions',
                      extra: const QuestionListArgs(
                        title: '项目实战场景',
                        query: QuestionQuery(
                          module: Module.pm,
                          types: {QuestionType.scenario},
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SectionHeader(title: '知识体系'),
            _CategoryList(module: Module.pm),
            const SectionHeader(title: 'PMP 知识体系'),
            _CategoryList(module: Module.pmp),
            const SectionHeader(title: '软考高项知识体系'),
            _CategoryList(module: Module.ruankao),
            const SectionHeader(
              title: '工具箱与计算器',
              subtitle: '项目管理模板与挣值/关键路径计算工具',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _EntryTile(
                    icon: Icons.description_outlined,
                    title: '项目管理模板工具箱',
                    subtitle: '章程、WBS、风险登记册等模板，可编辑保存导出',
                    onTap: () => context.push('/pm/templates'),
                  ),
                  const SizedBox(height: 8),
                  _EntryTile(
                    icon: Icons.calculate_outlined,
                    title: '项目管理计算器',
                    subtitle: 'EVM、PERT、关键路径、EMV、偏差分析',
                    onTap: () => context.push('/pm/calculators'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _startPractice(
    BuildContext context, {
    required String title,
    required QuestionQuery query,
  }) {
    context.push(
      '/practice',
      extra: PracticeRequest(
        mode: StudyMode.recall,
        title: title,
        query: query,
      ),
    );
  }

}

class _EntryTile extends StatelessWidget {
  const _EntryTile({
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

class _CategoryList extends ConsumerWidget {
  const _CategoryList({required this.module});

  final Module module;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    final counts = ref.watch(categoryCountsProvider).value ?? const {};

    return AsyncValueView<List<Category>>(
      value: categories,
      loading: const SizedBox.shrink(),
      builder: (all) {
        final tops = all
            .where((c) => c.parentId == null && c.module == module)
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
              ListTile(
                dense: true,
                title: Text(category.name),
                trailing: Text(
                  '${counts[category.id] ?? 0} 题',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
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
}
