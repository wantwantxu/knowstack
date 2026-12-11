import 'dart:async';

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

/// 自定义练习入口：按板块 / 子板块 / 难度 / 关键词组合筛选后再开始做题。
/// 默认不加载任何题目，避免一进来就列出全部。
class PracticeSetupPage extends ConsumerStatefulWidget {
  const PracticeSetupPage({
    super.key,
    this.initialModule,
    this.initialCategoryId,
  });

  final Module? initialModule;
  final String? initialCategoryId;

  @override
  ConsumerState<PracticeSetupPage> createState() => _PracticeSetupPageState();
}

class _PracticeSetupPageState extends ConsumerState<PracticeSetupPage> {
  Module? _module;
  String? _categoryId;
  String? _subCategoryId;
  final Set<int> _difficulties = {};
  final Set<QuestionType> _types = {};
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  String _keyword = '';
  QuestionSort _sort = QuestionSort.defaultOrder;
  int _limit = 20;

  @override
  void initState() {
    super.initState();
    _module = widget.initialModule;
    _categoryId = widget.initialCategoryId;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _keyword = value.trim());
    });
  }

  QuestionQuery buildQuery({int? limit}) {
    final types = _types.isEmpty ? null : Set<QuestionType>.from(_types);
    return QuestionQuery(
      module: _module,
      categoryId: _categoryId,
      subCategoryId: _subCategoryId,
      difficulties: _difficulties.isEmpty ? null : Set<int>.from(_difficulties),
      types: types,
      search: _keyword.isEmpty ? null : _keyword,
      sort: _sort,
      limit: limit ?? _limit,
    );
  }

  bool get _hasFilter =>
      _module != null ||
      _categoryId != null ||
      _subCategoryId != null ||
      _difficulties.isNotEmpty ||
      _types.isNotEmpty ||
      _keyword.isNotEmpty;

  void _clear() {
    setState(() {
      _module = null;
      _categoryId = null;
      _subCategoryId = null;
      _difficulties.clear();
      _types.clear();
      _searchController.clear();
      _keyword = '';
      _sort = QuestionSort.defaultOrder;
    });
  }

  void _start(StudyMode mode) {
    final query = buildQuery();
    final scope = <String>[
      if (_module != null) _module!.label,
      if (_categoryId != null) _categoryId!,
      if (_difficulties.isNotEmpty)
        _difficulties.map((d) => d.difficultyLabel).join('/'),
      if (_keyword.isNotEmpty) '“$_keyword”',
    ].join(' · ');
    context.push(
      '/practice',
      extra: PracticeRequest(
        mode: mode,
        title: scope.isEmpty ? '自定义练习' : '练习 · $scope',
        query: query,
      ),
    );
  }

  void _viewList() {
    context.push(
      '/questions',
      extra: QuestionListArgs(
        title: '选题结果',
        subtitle: _filterSummary(),
        query: buildQuery(limit: null),
      ),
    );
  }

  String _filterSummary() {
    final parts = <String>[
      if (_module != null) _module!.label,
      if (_categoryId != null) _categoryId!,
      if (_difficulties.isNotEmpty)
        '难度 ${_difficulties.map((d) => d.difficultyLabel).join('/')}',
      if (_keyword.isNotEmpty) '关键词 $_keyword',
    ];
    return parts.isEmpty ? '全部题目' : parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final countQuery = _hasFilter ? buildQuery(limit: null) : null;
    final countAsync = countQuery == null
        ? null
        : ref.watch(questionCountProvider(countQuery));

    return Scaffold(
      appBar: AppBar(
        title: const Text('自定义练习'),
        actions: [
          if (_hasFilter)
            TextButton(onPressed: _clear, child: const Text('重置')),
        ],
      ),
      body: AsyncValueView<List<Category>>(
        value: categories,
        builder: (all) {
          final modules = <Module>{
            for (final c in all)
              if (c.parentId == null) c.module,
          }.toList()..sort((a, b) => a.index.compareTo(b.index));
          final topCategories = all
              .where(
                (c) =>
                    c.parentId == null &&
                    (_module == null || c.module == _module),
              )
              .toList()
            ..sort((a, b) => a.order.compareTo(b.order));
          final subCategories = all
              .where(
                (c) =>
                    c.parentId != null &&
                    (_categoryId == null || c.parentId == _categoryId),
              )
              .toList()
            ..sort((a, b) => a.order.compareTo(b.order));

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  children: [
                    _IntroCard(countAsync: countAsync, hasFilter: _hasFilter),
                    const SizedBox(height: 16),
                    _FilterSection(
                      title: '知识模块',
                      icon: Icons.grid_view_rounded,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _FilterChip(
                            label: '全部',
                            selected: _module == null,
                            onTap: () => setState(() {
                              _module = null;
                              _categoryId = null;
                              _subCategoryId = null;
                            }),
                          ),
                          for (final module in modules)
                            _FilterChip(
                              label: module.label,
                              selected: _module == module,
                              onTap: () => setState(() {
                                // 切换模块时清除已选板块，避免跨模块冲突
                                if (_module != module) {
                                  _module = module;
                                  _categoryId = null;
                                  _subCategoryId = null;
                                }
                              }),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _FilterSection(
                      title: '练习板块',
                      icon: Icons.folder_outlined,
                      subtitle: '可先选模块再选具体板块',
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _FilterChip(
                            label: '全部板块',
                            selected: _categoryId == null,
                            onTap: () => setState(() {
                              _categoryId = null;
                              _subCategoryId = null;
                            }),
                          ),
                          for (final category in topCategories)
                            _FilterChip(
                              label: category.name,
                              selected: _categoryId == category.id,
                              onTap: () => setState(() {
                                if (_categoryId != category.id) {
                                  _categoryId = category.id;
                                  _subCategoryId = null;
                                }
                              }),
                            ),
                        ],
                      ),
                    ),
                    if (_categoryId != null && subCategories.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _FilterSection(
                        title: '细分知识点',
                        icon: Icons.subdirectory_arrow_right,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _FilterChip(
                              label: '全部',
                              selected: _subCategoryId == null,
                              onTap: () =>
                                  setState(() => _subCategoryId = null),
                            ),
                            for (final sub in subCategories)
                              _FilterChip(
                                label: sub.name,
                                selected: _subCategoryId == sub.id,
                                onTap: () => setState(() =>
                                    _subCategoryId = sub.id),
                              ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    _FilterSection(
                      title: '难度等级',
                      icon: Icons.speed,
                      subtitle: '可多选，不选表示全部难度',
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final level in kDifficultyLevels)
                            _FilterChip(
                              label: level.difficultyShortLabel,
                              selected: _difficulties.contains(level),
                              color: _difficultyColor(level),
                              onTap: () => setState(() {
                                if (!_difficulties.remove(level)) {
                                  _difficulties.add(level);
                                }
                              }),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _FilterSection(
                      title: '题型',
                      icon: Icons.quiz_outlined,
                      subtitle: '不选表示全部题型',
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final type in QuestionType.values)
                            _FilterChip(
                              label: type.label,
                              selected: _types.contains(type),
                              onTap: () => setState(() {
                                if (!_types.remove(type)) _types.add(type);
                              }),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _FilterSection(
                      title: '关键词搜索',
                      icon: Icons.search,
                      subtitle: '匹配题干、标题、知识点与标签',
                      child: TextField(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                        decoration: InputDecoration(
                          hintText: '例如：线程池、索引、GC、死锁',
                          prefixIcon: const Icon(Icons.search, size: 20),
                          suffixIcon: _keyword.isEmpty
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.clear, size: 20),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _keyword = '');
                                  },
                                ),
                          border: const OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _FilterSection(
                      title: '排序与题量',
                      icon: Icons.tune,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final entry in _sortOptions)
                                _FilterChip(
                                  label: entry.$2,
                                  selected: _sort == entry.$1,
                                  onTap: () =>
                                      setState(() => _sort = entry.$1),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Text(
                                '每次题量',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              const Spacer(),
                              Text(
                                '$_limit 题',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                            ],
                          ),
                          Slider(
                            value: _limit.toDouble(),
                            min: 5,
                            max: 100,
                            divisions: 19,
                            label: '$_limit',
                            onChanged: (v) =>
                                setState(() => _limit = v.round()),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              _BottomBar(
                countAsync: countAsync,
                hasFilter: _hasFilter,
                onRecall: () => _start(StudyMode.recall),
                onChoice: () => _start(StudyMode.choice),
                onViewList: _viewList,
              ),
            ],
          );
        },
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

  Color _difficultyColor(int level) => AppTheme.difficultyColor(level);
}

class _IntroCard extends StatelessWidget {
  const _IntroCard({required this.countAsync, required this.hasFilter});

  final AsyncValue<int>? countAsync;
  final bool hasFilter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String countText = '选择条件后显示题量';
    if (countAsync != null) {
      countText = countAsync!.when(
        data: (n) => '匹配 $n 道题',
        loading: () => '统计中…',
        error: (_, _) => '统计失败',
      );
    }
    return Card(
      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.tune, size: 32, color: theme.colorScheme.primary),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hasFilter ? countText : '定制你的练习范围',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '按板块、难度和关键词精准选题，只练你想练的内容。',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({
    required this.title,
    required this.icon,
    required this.child,
    this.subtitle,
  });

  final String title;
  final IconData icon;
  final Widget child;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  subtitle!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.color,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = color ?? theme.colorScheme.primary;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      avatar: selected
          ? CircleAvatar(
              backgroundColor: activeColor,
              radius: 4,
            )
          : null,
      onSelected: (_) => onTap(),
      color: selected
          ? WidgetStateProperty.all(activeColor.withValues(alpha: 0.16))
          : null,
      labelStyle: TextStyle(
        color: selected ? activeColor : theme.colorScheme.onSurfaceVariant,
        fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
        fontSize: 13,
      ),
      side: WidgetStateBorderSide.resolveWith(
        (states) => BorderSide(
          color: selected ? activeColor : theme.colorScheme.outlineVariant,
        ),
      ),
      visualDensity: VisualDensity.compact,
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.countAsync,
    required this.hasFilter,
    required this.onRecall,
    required this.onChoice,
    required this.onViewList,
  });

  final AsyncValue<int>? countAsync;
  final bool hasFilter;
  final VoidCallback onRecall;
  final VoidCallback onChoice;
  final VoidCallback onViewList;

  @override
  Widget build(BuildContext context) {
    final count = countAsync?.value ?? 0;
    final enabled = !hasFilter || count > 0;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: enabled ? onRecall : null,
                    icon: const Icon(Icons.auto_stories, size: 18),
                    label: const Text('背题模式'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: enabled ? onChoice : null,
                    icon: const Icon(Icons.quiz_outlined, size: 18),
                    label: const Text('选择题模式'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            TextButton.icon(
              onPressed: enabled ? onViewList : null,
              icon: const Icon(Icons.list_alt, size: 18),
              label: const Text('先看看筛出的题目'),
            ),
          ],
        ),
      ),
    );
  }
}
