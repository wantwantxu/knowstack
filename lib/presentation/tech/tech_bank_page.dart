import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/models/navigation_args.dart';
import '../../application/providers/question_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/enums.dart';
import '../../domain/repositories/question_repository.dart';
import '../widgets/async_value_view.dart';
import '../widgets/tech_widgets.dart';

class TechBankPage extends ConsumerWidget {
  const TechBankPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('技术题库'),
        actions: [
          const ThemeModeToggle(),
          IconButton(
            tooltip: '搜索题目',
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
          IconButton(
            tooltip: '自定义练习',
            icon: const Icon(Icons.tune),
            onPressed: () => context.push('/practice/setup'),
          ),
        ],
      ),
      body: TechCanvas(
        child: AsyncValueView<List<Category>>(
          value: categories,
          builder: (all) {
            final tops = all
                .where((c) => c.parentId == null && c.module == Module.tech)
                .toList()
              ..sort((a, b) => a.order.compareTo(b.order));
            if (tops.isEmpty) {
              return const EmptyState(
                icon: Icons.menu_book_outlined,
                title: '题库为空',
                description: '请前往「我的 → 题库管理」导入题库',
              );
            }
            return RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(categoriesProvider);
                ref.invalidate(categoryCountsProvider);
                ref.invalidate(subCategoryCountsProvider);
              },
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                itemCount: tops.length,
                itemBuilder: (context, index) {
                  final category = tops[index];
                  final children = all
                      .where((c) => c.parentId == category.id)
                      .toList()
                    ..sort((a, b) => a.order.compareTo(b.order));
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child:
                        _CategoryCard(category: category, children: children),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CategoryCard extends ConsumerWidget {
  const _CategoryCard({required this.category, required this.children});

  final Category category;
  final List<Category> children;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counts = ref.watch(categoryCountsProvider).value ?? const {};
    final subCounts = ref.watch(subCategoryCountsProvider).value ?? const {};
    final theme = Theme.of(context);
    final accent = AppTheme.categoryAccent(category.id);

    return TechPanel(
      accent: accent,
      padding: EdgeInsets.zero,
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: false,
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          childrenPadding: const EdgeInsets.only(bottom: 6),
          title: Text(
            category.name,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
            ),
          ),
          subtitle: Text(
            '${counts[category.id] ?? 0} 题 · ${children.length} 个子板块',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  accent,
                  Color.lerp(accent, theme.colorScheme.tertiary, 0.45)!,
                ],
              ),
              border: Border.all(color: accent.withValues(alpha: 0.5)),
            ),
            child: const Icon(Icons.auto_stories_outlined,
                size: 20, color: Colors.white),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: LinearGradient(
                    colors: [
                      accent,
                      theme.colorScheme.tertiary.withValues(alpha: 0.2),
                    ],
                  ),
                ),
              ),
            ),
            ListTile(
              dense: true,
              title: const Text('全部题目'),
              trailing: Icon(Icons.chevron_right,
                  size: 20, color: theme.colorScheme.primary),
              onTap: () => context.push(
                '/questions',
                extra: QuestionListArgs(
                  title: category.name,
                  query: QuestionQuery(categoryId: category.id),
                ),
              ),
            ),
            for (final child in children)
              ListTile(
                dense: true,
                title: Text(child.name),
                trailing: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: accent.withValues(alpha: 0.35)),
                  ),
                  child: Text(
                    '${subCounts[child.id] ?? 0}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                onTap: () => context.push(
                  '/questions',
                  extra: QuestionListArgs(
                    title: child.name,
                    subtitle: category.name,
                    query: QuestionQuery(
                      categoryId: category.id,
                      subCategoryId: child.id,
                      includeSubcategories: false,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}
