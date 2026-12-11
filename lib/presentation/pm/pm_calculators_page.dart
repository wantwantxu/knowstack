import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/services/pm_calculators.dart';

/// 项目管理计算器集合页，每个工具提供输入、结果、公式、含义与管理建议。
class PmCalculatorsPage extends ConsumerStatefulWidget {
  const PmCalculatorsPage({super.key});

  @override
  ConsumerState<PmCalculatorsPage> createState() => _PmCalculatorsPageState();
}

class _PmCalculatorsPageState extends ConsumerState<PmCalculatorsPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const _tabs = [
    (label: '挣值管理', icon: Icons.trending_up),
    (label: '偏差分析', icon: Icons.compare_arrows),
    (label: 'PERT', icon: Icons.schedule),
    (label: 'EMV', icon: Icons.warning_amber_outlined),
    (label: '关键路径', icon: Icons.account_tree_outlined),
    (label: '沟通渠道', icon: Icons.forum_outlined),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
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
        title: const Text('项目管理计算器'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            for (final tab in _tabs)
              Tab(text: tab.label, icon: Icon(tab.icon, size: 18)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _EvmCalculator(),
          _VarianceCalculator(),
          _PertCalculator(),
          _EmvCalculator(),
          _CriticalPathCalculator(),
          _ChannelsCalculator(),
        ],
      ),
    );
  }
}

/// 计算器输入表单的基类 state mixin，提供统一的"计算/清空/结果"交互。
mixin _CalculatorState<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  Calculation? _calculation;

  Calculation? get calculation => _calculation;

  void updateCalculation(Calculation value) {
    setState(() => _calculation = value);
  }

  void clearCalculation(void Function() reset) {
    setState(() {
      _calculation = null;
      reset();
    });
  }

  Widget buildResultView(BuildContext context) {
    final value = _calculation;
    if (value == null) return const SizedBox.shrink();
    return _ResultCard(calculation: value);
  }

  Widget buildActions({
    required VoidCallback onCalculate,
    required VoidCallback onClear,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: FilledButton.icon(
              onPressed: onCalculate,
              icon: const Icon(Icons.calculate_outlined, size: 18),
              label: const Text('计算'),
            ),
          ),
          const SizedBox(width: 12),
          OutlinedButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.clear_all, size: 18),
            label: const Text('清空'),
          ),
        ],
      ),
    );
  }
}

/// 数字输入控件，带单位后缀与校验。
class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.label,
    required this.controller,
    this.hint,
    this.suffix,
    this.helper,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? suffix;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*')),
        ],
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          suffixText: suffix,
          helperText: helper,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
      ),
    );
  }
}

double _parseDouble(TextEditingController controller) =>
    double.tryParse(controller.text.trim()) ?? double.nan;

/// EVM 挣值计算器。
class _EvmCalculator extends ConsumerStatefulWidget {
  const _EvmCalculator();

  @override
  ConsumerState<_EvmCalculator> createState() => _EvmCalculatorState();
}

class _EvmCalculatorState extends ConsumerState<_EvmCalculator>
    with _CalculatorState<_EvmCalculator> {
  final _bac = TextEditingController();
  final _pv = TextEditingController();
  final _ev = TextEditingController();
  final _ac = TextEditingController();
  String _method = 'typical';

  @override
  void dispose() {
    _bac.dispose();
    _pv.dispose();
    _ev.dispose();
    _ac.dispose();
    super.dispose();
  }

  void _calculate() {
    final bac = _parseDouble(_bac);
    final pv = _parseDouble(_pv);
    final ev = _parseDouble(_ev);
    final ac = _parseDouble(_ac);
    if (bac.isNaN || pv.isNaN || ev.isNaN || ac.isNaN) {
      updateCalculation(Calculation.invalid('请完整填写 BAC、PV、EV、AC。'));
      return;
    }
    updateCalculation(calculateEvm(
      bac: bac,
      pv: pv,
      ev: ev,
      ac: ac,
      eacMethod: _method,
    ));
  }

  void _clear() {
    clearCalculation(() {
      _bac.clear();
      _pv.clear();
      _ev.clear();
      _ac.clear();
      _method = 'typical';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _IntroTip(
          text: '输入完工预算 BAC、当前时点的计划价值 PV、挣值 EV、实际成本 AC。'
              '若只有完成百分比，可用下方的"成本偏差分析"工具。',
        ),
        _NumberField(
            label: 'BAC 完工预算', controller: _bac, hint: '1000000', suffix: '元'),
        _NumberField(
            label: 'PV 计划价值', controller: _pv, hint: '500000', suffix: '元'),
        _NumberField(
            label: 'EV 挣值（实际完成工作的预算价值）',
            controller: _ev,
            hint: '400000',
            suffix: '元'),
        _NumberField(
            label: 'AC 实际成本', controller: _ac, hint: '600000', suffix: '元'),
        const SizedBox(height: 4),
        Text('EAC 估算方法', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          children: [
            for (final entry in const [
              ('typical', '按 CPI 推算'),
              ('atypical', '剩余按预算'),
              ('both', 'CPI × SPI'),
            ])
              ChoiceChip(
                label: Text(entry.$2),
                selected: _method == entry.$1,
                onSelected: (value) => setState(() => _method = entry.$1),
              ),
          ],
        ),
        buildActions(onCalculate: _calculate, onClear: _clear),
        buildResultView(context),
      ],
    );
  }
}

/// 成本/进度偏差分析：输入预算与百分比，内部换算为 PV/EV/EAC。
class _VarianceCalculator extends ConsumerStatefulWidget {
  const _VarianceCalculator();

  @override
  ConsumerState<_VarianceCalculator> createState() => _VarianceCalculatorState();
}

class _VarianceCalculatorState extends ConsumerState<_VarianceCalculator>
    with _CalculatorState<_VarianceCalculator> {
  final _budget = TextEditingController();
  final _planned = TextEditingController();
  final _actual = TextEditingController();
  final _cost = TextEditingController();

  @override
  void dispose() {
    _budget.dispose();
    _planned.dispose();
    _actual.dispose();
    _cost.dispose();
    super.dispose();
  }

  void _calculate() {
    final budget = _parseDouble(_budget);
    final planned = _parseDouble(_planned);
    final actual = _parseDouble(_actual);
    final cost = _parseDouble(_cost);
    if (budget.isNaN || planned.isNaN || actual.isNaN || cost.isNaN) {
      updateCalculation(Calculation.invalid('请完整填写预算、计划/实际完成百分比与实际成本。'));
      return;
    }
    updateCalculation(calculateVariance(
      budget: budget,
      plannedPercent: planned,
      actualPercent: actual,
      actualCost: cost,
    ));
  }

  void _clear() => clearCalculation(() {
        _budget.clear();
        _planned.clear();
        _actual.clear();
        _cost.clear();
      });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _IntroTip(
          text: '例：项目预算 100 万元，计划完成 50%，实际完成 40%，支出 60 万元。',
        ),
        _NumberField(
            label: '项目总预算 BAC', controller: _budget, hint: '1000000', suffix: '元'),
        _NumberField(
            label: '计划完成百分比', controller: _planned, hint: '50', suffix: '%'),
        _NumberField(
            label: '实际完成百分比', controller: _actual, hint: '40', suffix: '%'),
        _NumberField(
            label: '实际支出 AC', controller: _cost, hint: '600000', suffix: '元'),
        buildActions(onCalculate: _calculate, onClear: _clear),
        buildResultView(context),
      ],
    );
  }
}

/// PERT / 三点估算。
class _PertCalculator extends ConsumerStatefulWidget {
  const _PertCalculator();

  @override
  ConsumerState<_PertCalculator> createState() => _PertCalculatorState();
}

class _PertCalculatorState extends ConsumerState<_PertCalculator>
    with _CalculatorState<_PertCalculator> {
  final _optimistic = TextEditingController();
  final _mostLikely = TextEditingController();
  final _pessimistic = TextEditingController();
  final _target = TextEditingController();

  @override
  void dispose() {
    _optimistic.dispose();
    _mostLikely.dispose();
    _pessimistic.dispose();
    _target.dispose();
    super.dispose();
  }

  void _calculate() {
    final o = _parseDouble(_optimistic);
    final m = _parseDouble(_mostLikely);
    final p = _parseDouble(_pessimistic);
    final target = _target.text.trim().isEmpty ? 0.0 : _parseDouble(_target);
    if (o.isNaN || m.isNaN || p.isNaN) {
      updateCalculation(Calculation.invalid('请填写乐观、最可能与悲观三种估算值。'));
      return;
    }
    updateCalculation(calculatePert(
        optimistic: o, mostLikely: m, pessimistic: p, target: target));
  }

  void _clear() => clearCalculation(() {
        _optimistic.clear();
        _mostLikely.clear();
        _pessimistic.clear();
        _target.clear();
      });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _IntroTip(
          text: '三点估算可同时用于工期（天）与成本（元）。可选填目标值以估算达成概率。',
        ),
        _NumberField(
            label: '乐观估算 O', controller: _optimistic, hint: '6', suffix: '天/元'),
        _NumberField(
            label: '最可能估算 M', controller: _mostLikely, hint: '10', suffix: '天/元'),
        _NumberField(
            label: '悲观估算 P', controller: _pessimistic, hint: '20', suffix: '天/元'),
        _NumberField(
            label: '目标值（可选）',
            controller: _target,
            hint: '例如承诺交付工期',
            suffix: '天/元'),
        buildActions(onCalculate: _calculate, onClear: _clear),
        buildResultView(context),
      ],
    );
  }
}

/// 风险 EMV。
class _EmvCalculator extends ConsumerStatefulWidget {
  const _EmvCalculator();

  @override
  ConsumerState<_EmvCalculator> createState() => _EmvCalculatorState();
}

class _EmvCalculatorState extends ConsumerState<_EmvCalculator>
    with _CalculatorState<_EmvCalculator> {
  final List<_RiskInput> _risks = [_RiskInput()];

  void _add() => setState(() => _risks.add(_RiskInput()));

  void _remove(int index) => setState(() => _risks.removeAt(index));

  void _calculate() {
    final rows = <Map<String, double>>[];
    for (final risk in _risks) {
      final probability = _parseDouble(risk.probability);
      final impact = _parseDouble(risk.impact);
      if (probability.isNaN || impact.isNaN) {
        updateCalculation(Calculation.invalid('请填写每一项风险的概率与影响金额。'));
        return;
      }
      rows.add({'probability': probability, 'impact': impact});
    }
    updateCalculation(calculateEmv(rows));
  }

  void _clear() => clearCalculation(() {
        for (final risk in _risks) {
          risk.probability.clear();
          risk.impact.clear();
        }
        _risks
          ..clear()
          ..add(_RiskInput());
      });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _IntroTip(
          text: 'EMV = 概率 × 影响金额。威胁填正值表示预计损失，机会填正值表示预计收益，可混合求和。',
        ),
        for (var i = 0; i < _risks.length; i++)
          _RiskRow(
            index: i,
            input: _risks[i],
            canRemove: _risks.length > 1,
            onRemove: () => _remove(i),
          ),
        TextButton.icon(
          onPressed: _add,
          icon: const Icon(Icons.add),
          label: const Text('添加一项风险'),
        ),
        buildActions(onCalculate: _calculate, onClear: _clear),
        buildResultView(context),
      ],
    );
  }
}

class _RiskInput {
  final probability = TextEditingController();
  final impact = TextEditingController();
}

class _RiskRow extends StatelessWidget {
  const _RiskRow({
    required this.index,
    required this.input,
    required this.canRemove,
    required this.onRemove,
  });

  final int index;
  final _RiskInput input;
  final bool canRemove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('风险 ${index + 1}',
                    style: Theme.of(context).textTheme.titleSmall),
                const Spacer(),
                if (canRemove)
                  IconButton(
                    tooltip: '删除',
                    icon: const Icon(Icons.delete_outline, size: 20),
                    onPressed: onRemove,
                  ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: _NumberField(
                    label: '发生概率',
                    controller: input.probability,
                    hint: '0.3',
                    helper: '0~1',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _NumberField(
                    label: '影响金额',
                    controller: input.impact,
                    hint: '100000',
                    suffix: '元',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 关键路径 CPM。
class _CriticalPathCalculator extends ConsumerStatefulWidget {
  const _CriticalPathCalculator();

  @override
  ConsumerState<_CriticalPathCalculator> createState() =>
      _CriticalPathCalculatorState();
}

class _CriticalPathCalculatorState extends ConsumerState<_CriticalPathCalculator>
    with _CalculatorState<_CriticalPathCalculator> {
  final List<_ActivityInput> _activities = [
    _ActivityInput(name: 'A', duration: '3'),
    _ActivityInput(name: 'B', duration: '4', predecessors: 'A'),
    _ActivityInput(name: 'D', duration: '5', predecessors: 'B'),
  ];

  void _add() => setState(() => _activities.add(_ActivityInput()));
  void _remove(int index) => setState(() => _activities.removeAt(index));

  void _calculate() {
    final list = <CpmActivity>[];
    for (final input in _activities) {
      final name = input.name.text.trim();
      final duration = _parseDouble(input.duration);
      if (name.isEmpty || duration.isNaN || duration < 0) {
        updateCalculation(Calculation.invalid('请填写活动名称与非负工期。'));
        return;
      }
      final predecessors = input.predecessors.text
          .split(RegExp(r'[,，\s]+'))
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      list.add(CpmActivity(
          name: name, duration: duration, predecessors: predecessors));
    }
    updateCalculation(calculateCriticalPath(list));
  }

  void _clear() => clearCalculation(() {
        for (final input in _activities) {
          input.name.clear();
          input.duration.clear();
          input.predecessors.clear();
        }
        _activities
          ..clear()
          ..add(_ActivityInput());
      });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _IntroTip(
          text: '填写活动名称、工期与前置活动（多个用逗号分隔，无前置留空）。'
              '系统自动推导总工期、关键路径和总时差。',
        ),
        for (var i = 0; i < _activities.length; i++)
          _ActivityRow(
            index: i,
            input: _activities[i],
            canRemove: _activities.length > 1,
            onRemove: () => _remove(i),
          ),
        TextButton.icon(
          onPressed: _add,
          icon: const Icon(Icons.add),
          label: const Text('添加活动'),
        ),
        buildActions(onCalculate: _calculate, onClear: _clear),
        buildResultView(context),
      ],
    );
  }
}

class _ActivityInput {
  _ActivityInput({String? name, String? duration, String? predecessors})
      : name = TextEditingController(text: name),
        duration = TextEditingController(text: duration),
        predecessors = TextEditingController(text: predecessors);

  final TextEditingController name;
  final TextEditingController duration;
  final TextEditingController predecessors;
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.index,
    required this.input,
    required this.canRemove,
    required this.onRemove,
  });

  final int index;
  final _ActivityInput input;
  final bool canRemove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Text('活动 ${index + 1}',
                    style: Theme.of(context).textTheme.titleSmall),
                const Spacer(),
                if (canRemove)
                  IconButton(
                    tooltip: '删除',
                    icon: const Icon(Icons.delete_outline, size: 20),
                    onPressed: onRemove,
                  ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: _NumberField(
                      label: '名称', controller: input.name, hint: 'A'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _NumberField(
                      label: '工期', controller: input.duration, hint: '3'),
                ),
              ],
            ),
            _NumberField(
              label: '前置活动（逗号分隔）',
              controller: input.predecessors,
              hint: '例如 A,B',
            ),
          ],
        ),
      ),
    );
  }
}

/// 沟通渠道。
class _ChannelsCalculator extends ConsumerStatefulWidget {
  const _ChannelsCalculator();

  @override
  ConsumerState<_ChannelsCalculator> createState() =>
      _ChannelsCalculatorState();
}

class _ChannelsCalculatorState extends ConsumerState<_ChannelsCalculator>
    with _CalculatorState<_ChannelsCalculator> {
  final _people = TextEditingController();

  @override
  void dispose() {
    _people.dispose();
    super.dispose();
  }

  void _calculate() {
    final people = _parseDouble(_people);
    if (people.isNaN) {
      updateCalculation(Calculation.invalid('请填写团队成员人数。'));
      return;
    }
    updateCalculation(calculateChannels(people));
  }

  void _clear() =>
      clearCalculation(() => _people.clear());

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _IntroTip(
          text: '沟通渠道数 = n(n−1)/2。人数越多，沟通复杂度呈二次增长。',
        ),
        _NumberField(
            label: '团队成员人数',
            controller: _people,
            hint: '例如 5',
            suffix: '人'),
        buildActions(onCalculate: _calculate, onClear: _clear),
        buildResultView(context),
      ],
    );
  }
}

class _IntroTip extends StatelessWidget {
  const _IntroTip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: theme.textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.calculation});

  final Calculation calculation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (!calculation.isValid) {
      return Card(
        color: theme.colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            calculation.interpretation,
            style: TextStyle(color: theme.colorScheme.onErrorContainer),
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.fact_check_outlined,
                        size: 18, color: theme.colorScheme.primary),
                    const SizedBox(width: 6),
                    Text('计算结果',
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 12),
                for (final line in calculation.results)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                line.label,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: line.emphasis
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                            Text(
                              line.value,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: line.emphasis
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.onSurface,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        if (line.note != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              line.note!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _InfoBlock(
            icon: Icons.functions, title: '计算公式', content: calculation.formula),
        const SizedBox(height: 12),
        _InfoBlock(
            icon: Icons.lightbulb_outlined,
            title: '结果含义',
            content: calculation.interpretation),
        const SizedBox(height: 12),
        _InfoBlock(
            icon: Icons.tips_and_updates_outlined,
            title: '管理建议',
            content: calculation.advice),
      ],
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({
    required this.icon,
    required this.title,
    required this.content,
  });

  final IconData icon;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: theme.colorScheme.primary),
                const SizedBox(width: 6),
                Text(title,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 8),
            Text(content, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
