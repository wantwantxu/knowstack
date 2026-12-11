import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers/question_providers.dart';
import '../../domain/entities/exam.dart';
import '../../domain/repositories/question_repository.dart';
import '../widgets/async_value_view.dart';
import '../widgets/common_widgets.dart';

/// 模拟考试入口：选择考试类型、题量、时长与知识范围。
class ExamSetupPage extends ConsumerStatefulWidget {
  const ExamSetupPage({super.key});

  @override
  ConsumerState<ExamSetupPage> createState() => _ExamSetupPageState();
}

class _ExamSetupPageState extends ConsumerState<ExamSetupPage> {
  String _presetId = examPresets.first.id;
  int _count = examPresets.first.defaultCount;
  int _minutes = examPresets.first.defaultMinutes;
  String? _categoryId;

  ExamPreset get _preset =>
      examPresets.firstWhere((p) => p.id == _presetId);

  void _selectPreset(ExamPreset preset) {
    setState(() {
      _presetId = preset.id;
      _count = preset.defaultCount;
      _minutes = preset.defaultMinutes;
      _categoryId = null;
    });
  }

  void _start() {
    final preset = _preset;
    final query = QuestionQuery(
      module: preset.module,
      categoryId: _categoryId,
      types: preset.types,
      sort: QuestionSort.random,
      limit: _count,
    );
    context.push(
      '/exam/take',
      extra: ExamConfig(
        presetId: preset.id,
        title: preset.name,
        query: query,
        questionCount: _count,
        minutes: _minutes,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('模拟考试')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              '选择考试类型后，可自定义题量、时长与知识范围。考试统一计时，'
              '交卷后生成分析报告，答题记录计入错题本与学习统计。',
              style: TextStyle(fontSize: 13),
            ),
          ),
          const SectionHeader(title: '考试类型'),
          for (final preset in examPresets)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                child: RadioListTile<String>(
                  value: preset.id,
                  groupValue: _presetId,
                  onChanged: (_) => _selectPreset(preset),
                  title: Text(preset.name),
                  subtitle: Text(preset.description),
                  secondary: const Icon(Icons.quiz_outlined),
                ),
              ),
            ),
          const SectionHeader(title: '考试设置'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.numbers, size: 20),
                        const SizedBox(width: 8),
                        const Text('题目数量'),
                        const Spacer(),
                        Text('$_count 题',
                            style: Theme.of(context).textTheme.titleSmall),
                      ],
                    ),
                    Slider(
                      value: _count.toDouble(),
                      min: 5,
                      max: 80,
                      divisions: 15,
                      label: '$_count',
                      onChanged: (v) => setState(() => _count = v.round()),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.timer_outlined, size: 20),
                        const SizedBox(width: 8),
                        const Text('考试时长'),
                        const Spacer(),
                        Text('$_minutes 分钟',
                            style: Theme.of(context).textTheme.titleSmall),
                      ],
                    ),
                    Slider(
                      value: _minutes.toDouble(),
                      min: 10,
                      max: 120,
                      divisions: 22,
                      label: '$_minutes',
                      onChanged: (v) => setState(() => _minutes = v.round()),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SectionHeader(
            title: '知识范围',
            subtitle: '可选：限定到某一分类，留空表示全部',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AsyncValueView(
              value: categories,
              loading: const SizedBox(height: 60),
              builder: (all) {
                final tops = all
                    .where((c) =>
                        c.parentId == null && c.module == _preset.module)
                    .toList()
                  ..sort((a, b) => a.order.compareTo(b.order));
                if (tops.isEmpty) {
                  return const Text('该考试类型暂无分类数据');
                }
                return Card(
                  child: Column(
                    children: [
                      ListTile(
                        dense: true,
                        leading: const Icon(Icons.all_inclusive),
                        title: const Text('全部范围'),
                        trailing: _categoryId == null
                            ? const Icon(Icons.check, size: 20)
                            : null,
                        onTap: () => setState(() => _categoryId = null),
                      ),
                      for (final category in tops)
                        ListTile(
                          dense: true,
                          title: Text(category.name),
                          trailing: _categoryId == category.id
                              ? const Icon(Icons.check, size: 20)
                              : null,
                          onTap: () =>
                              setState(() => _categoryId = category.id),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: _start,
            icon: const Icon(Icons.play_arrow),
            label: Text('开始考试（$_count 题 / $_minutes 分钟）'),
          ),
        ),
      ),
    );
  }
}
