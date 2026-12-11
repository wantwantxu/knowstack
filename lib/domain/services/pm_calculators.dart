/// 项目管理计算工具：纯 Dart 实现，不依赖 Flutter，便于单元测试。
///
/// 每个计算器返回 [Calculation]：
///  - [results]：带说明的计算结果行
///  - [formula]：使用的公式
///  - [interpretation]：结果含义
///  - [advice]：实际管理建议
library;

import 'dart:math' as math;

/// 一行计算结果。
class ResultLine {
  const ResultLine(this.label, this.value, {this.note, this.emphasis = false});

  final String label;
  final String value;
  final String? note;
  final bool emphasis;
}

/// 一次计算的完整输出。
class Calculation {
  const Calculation({
    required this.title,
    required this.results,
    required this.formula,
    required this.interpretation,
    required this.advice,
    this.error,
  });

  factory Calculation.invalid(String message) => Calculation(
        title: '无法计算',
        results: const [],
        formula: '—',
        interpretation: message,
        advice: '请检查输入项是否完整、数值是否合理。',
        error: message,
      );

  final String title;
  final List<ResultLine> results;
  final String formula;
  final String interpretation;
  final String advice;
  final String? error;

  bool get isValid => error == null;
}

String _fmt(double value, {int digits = 2}) {
  if (value.isNaN || value.isInfinite) return '—';
  var rounded = value.toStringAsFixed(digits);
  if (rounded.contains('.')) {
    rounded = rounded.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
  }
  return rounded;
}

String _money(double value) => _fmt(value, digits: 2);

/// 挣值管理（EVM）完整计算。
///
/// [bac] 完工预算，[pv] 计划价值，[ev] 挣值，[ac] 实际成本。
/// [eacMethod] 取 typical（按 CPI 推算，默认）、atypical（剩余按预算）或
/// both（同时考虑 CPI 与 SPI）。
Calculation calculateEvm({
  required double bac,
  required double pv,
  required double ev,
  required double ac,
  String eacMethod = 'typical',
}) {
  if (bac <= 0 || pv < 0 || ev < 0 || ac < 0) {
    return Calculation.invalid('BAC 必须大于 0，PV / EV / AC 不能为负数。');
  }

  final cv = ev - ac;
  final sv = ev - pv;
  final cpi = ac == 0 ? double.infinity : ev / ac;
  final spi = pv == 0 ? double.infinity : ev / pv;

  final double eac;
  final String eacFormula;
  switch (eacMethod) {
    case 'atypical':
      eac = ac + (bac - ev);
      eacFormula = 'EAC = AC + (BAC − EV)（剩余工作按原预算）';
    case 'both':
      final denominator = (ac == 0 ? 1.0 : ev / ac) *
          (pv == 0 ? 1.0 : ev / pv);
      eac = denominator == 0
          ? double.infinity
          : ac + (bac - ev) / denominator;
      eacFormula = 'EAC = AC + (BAC − EV) / (CPI × SPI)（同时考虑成本与进度）';
    case 'typical':
    default:
      eac = cpi.isInfinite || cpi == 0 ? double.infinity : bac / cpi;
      eacFormula = 'EAC = BAC / CPI（按当前成本绩效推算，最常用）';
  }

  final etc = eac - ac;
  final vac = bac - eac;
  final tcpiDenominator = bac - ac;
  final tcpi = tcpiDenominator == 0
      ? double.infinity
      : (bac - ev) / tcpiDenominator;

  final costState = cv >= 0 ? '成本节约' : '成本超支';
  final scheduleState = sv >= 0 ? '进度提前' : '进度落后';
  final cpiState = cpi >= 1 ? '成本效率良好' : '成本效率低下';
  final spiState = spi >= 1 ? '进度效率良好' : '进度效率低下';

  return Calculation(
    title: '挣值管理（EVM）',
    results: [
      ResultLine('CV 成本偏差', _money(cv),
          note: cv >= 0 ? '正值 = 低于预算' : '负值 = 超出预算', emphasis: true),
      ResultLine('SV 进度偏差', _money(sv),
          note: sv >= 0 ? '正值 = 进度提前' : '负值 = 进度落后', emphasis: true),
      ResultLine('CPI 成本绩效指数', _fmt(cpi),
          note: cpi >= 1 ? '每投入 1 元产出 ≥ 1 元价值' : '每投入 1 元产出不足 1 元价值'),
      ResultLine('SPI 进度绩效指数', _fmt(spi),
          note: spi >= 1 ? '实际进度达到或超过计划' : '实际进度落后于计划'),
      ResultLine('EAC 完工估算', _money(eac), note: eacFormula, emphasis: true),
      ResultLine('ETC 完工尚需成本', _money(etc),
          note: '从当前时点到完工预计还需投入'),
      ResultLine('VAC 完工偏差', _money(vac),
          note: vac >= 0 ? '预计低于预算完工' : '预计超出预算完工'),
      ResultLine('TCPI 完工尚需绩效指数', _fmt(tcpi),
          note: '剩余工作必须达到的成本效率（相对 BAC）'),
    ],
    formula: 'CV = EV − AC；SV = EV − PV；CPI = EV / AC；SPI = EV / PV；'
        'EAC 见上；ETC = EAC − AC；VAC = BAC − EAC；'
        'TCPI = (BAC − EV) / (BAC − AC)',
    interpretation: '当前项目「$costState、$scheduleState」，$cpiState，$spiState。'
        '按$eacMethod方式推算，完工成本约 ${_money(eac)}，'
        '相对预算${vac >= 0 ? '节约' : '超支'} ${_money(vac.abs())}。'
        'TCPI = ${_fmt(tcpi)}，意味着剩余工作必须以该效率执行才能控制在 BAC 内。',
    advice: _evmAdvice(cpi, spi, tcpi),
  );
}

String _evmAdvice(double cpi, double spi, double tcpi) {
  final buffer = <String>[];
  if (cpi < 1) {
    buffer.add('成本已超支：先定位超支科目（返工、外包、设备采购等），'
        '冻结非关键支出，对剩余工作重新估算，必要时走变更控制流程调整成本基准。');
  }
  if (spi < 1) {
    buffer.add('进度落后：用关键路径法分析延误是否落在关键活动上；'
        '在不牺牲质量的前提下评估快速跟进或赶工，并评估增加资源的边际成本。');
  }
  if (tcpi > 1.1) {
    buffer.add('TCPI 明显大于 1，按原预算完工难度很高：'
        '应向发起人和干系人如实汇报 EAC，申请追加预算或缩减范围，避免"报喜不报忧"。');
  }
  if (buffer.isEmpty) {
    buffer.add('成本与进度均在受控范围：保持当前节奏，持续监控 CPI/SPI 趋势，'
        '把挣值数据纳入周报，做到偏差早发现、早处理。');
  }
  return buffer.join('\n');
}

/// PERT / 三点估算（工期或成本）。
Calculation calculatePert({
  required double optimistic,
  required double mostLikely,
  required double pessimistic,
  double target = 0,
}) {
  if (optimistic < 0 || mostLikely < 0 || pessimistic < mostLikely ||
      mostLikely < optimistic) {
    return Calculation.invalid('需满足 0 ≤ 乐观 ≤ 最可能 ≤ 悲观。');
  }
  final expected = (optimistic + 4 * mostLikely + pessimistic) / 6;
  final standardDeviation = (pessimistic - optimistic) / 6;
  final variance = standardDeviation * standardDeviation;
  final range68 = '${
      _fmt(expected - standardDeviation)} ~ ${_fmt(expected + standardDeviation)}';
  final range95 = '${
      _fmt(expected - 2 * standardDeviation)} ~ ${_fmt(expected + 2 * standardDeviation)}';

  final results = <ResultLine>[
    ResultLine('期望值 Te', _fmt(expected),
        note: '最可能值权重为 4 的加权平均', emphasis: true),
    ResultLine('标准差 σ', _fmt(standardDeviation),
        note: '不确定性越大，σ 越大'),
    ResultLine('方差 σ²', _fmt(variance)),
    ResultLine('68% 置信区间', range68, note: 'Te ± 1σ'),
    ResultLine('95% 置信区间', range95, note: 'Te ± 2σ'),
  ];

  String? probabilityNote;
  if (target > 0 && standardDeviation > 0) {
    final z = (target - expected) / standardDeviation;
    probabilityNote = '目标值 $target 对应 Z = ${_fmt(z)}，'
        '按正态分布约 ${_fmt(_normalCdf(z) * 100, digits: 1)}% 的概率按期/按预算完成。';
    results.add(ResultLine('目标达成概率',
        '${_fmt(_normalCdf(z) * 100, digits: 1)}%', note: '基于正态近似'));
  }

  return Calculation(
    title: 'PERT / 三点估算',
    results: results,
    formula: 'Te = (O + 4M + P) / 6；σ = (P − O) / 6；方差 = σ²；'
        'Z = (目标值 − Te) / σ',
    interpretation: '期望值 ${_fmt(expected)}，标准差 ${_fmt(standardDeviation)}。'
        '$probabilityNote'
        '${probabilityNote == null ? '约 68% 的结果落在 $range68，约 95% 落在 $range95。' : ''}',
    advice: '三点估算比单点估算更能反映不确定性。'
        '当 σ 较大时说明风险高，应增加应急储备或先做原型验证；'
        '在关键路径上优先压缩 σ 大的活动，收益通常高于压缩非关键活动。'
        '多个独立活动串联时，项目总期望为各环节期望之和，总方差为各环节方差之和。',
  );
}

/// 标准正态分布累积分布函数（Abramowitz & Stegun 近似）。
double _normalCdf(double z) {
  const p = 0.2316419;
  const b1 = 0.319381530;
  const b2 = -0.356563782;
  const b3 = 1.781477937;
  const b4 = -1.821255978;
  const b5 = 1.330274429;
  const invSqrt2Pi = 0.3989422804014327;
  final x = z.abs();
  final t = 1 / (1 + p * x);
  final phi = invSqrt2Pi * math.exp(-x * x / 2);
  final tail = phi * t *
      (b1 + t * (b2 + t * (b3 + t * (b4 + t * b5))));
  return z >= 0 ? 1 - tail : tail;
}

/// 风险期望货币价值 EMV。
Calculation calculateEmv(List<Map<String, double>> risks) {
  if (risks.isEmpty) {
    return Calculation.invalid('请至少填写一项风险的概率与影响。');
  }
  var total = 0.0;
  final results = <ResultLine>[];
  for (var i = 0; i < risks.length; i++) {
    final probability = risks[i]['probability'] ?? 0;
    final impact = risks[i]['impact'] ?? 0;
    if (probability < 0 || probability > 1) {
      return Calculation.invalid('第 ${i + 1} 项风险的概率需在 0~1 之间（如 0.3 表示 30%）。');
    }
    final emv = probability * impact;
    total += emv;
    results.add(ResultLine(
      '风险 ${i + 1} EMV',
      _money(emv),
      note: '概率 ${_fmt(probability * 100, digits: 0)}% × 影响 ${_money(impact)}',
    ));
  }
  results.add(ResultLine('合计 EMV', _money(total),
      note: '威胁取负值、机会取正值可直接相加', emphasis: true));

  return Calculation(
    title: '风险期望货币价值（EMV）',
    results: results,
    formula: 'EMV = 概率 × 影响金额；总 EMV = Σ 各风险 EMV',
    interpretation: '所有风险的期望货币影响合计为 ${_money(total)}。'
        '这代表在概率加权意义下的平均损失/收益，不是最坏情况。',
    advice: '将合计 EMV 作为应急储备的重要参考，但不可直接等同储备金额；'
        '还应结合风险矩阵、最大可承受损失和干系人风险偏好。'
        '对 EMV 高且概率高的风险优先制定应对措施，定期更新概率与影响值。',
  );
}

/// 沟通渠道数量。
Calculation calculateChannels(double people) {
  if (people < 2 || people != people.roundToDouble() || people > 1000) {
    return Calculation.invalid('人数需为 2~1000 之间的整数。');
  }
  final n = people.round();
  final channels = n * (n - 1) ~/ 2;
  return Calculation(
    title: '沟通渠道计算',
    results: [
      ResultLine('团队成员数', '$n 人'),
      ResultLine('潜在沟通渠道', '$channels 条',
          note: '随人数呈二次增长', emphasis: true),
    ],
    formula: '沟通渠道数 = n × (n − 1) / 2',
    interpretation: '$n 人团队存在 $channels 条潜在双向沟通渠道。'
        '人数每增加一人，新增 ${n - 1} 条渠道。',
    advice: '渠道数量激增时，靠"人找人"的沟通方式会迅速失效。'
        '应建立沟通管理计划：明确会议机制、周报模板、信息发布渠道和升级路径，'
        '用一对一、会议和报告替代无序的全员沟通。',
  );
}

/// 活动（用于关键路径计算）。
class CpmActivity {
  const CpmActivity({
    required this.name,
    required this.duration,
    this.predecessors = const [],
  });

  final String name;
  final double duration;
  final List<String> predecessors;
}

/// 关键路径法（CPM）前向/后向推导。
Calculation calculateCriticalPath(List<CpmActivity> activities) {
  if (activities.isEmpty) {
    return Calculation.invalid('请至少填写一项活动。');
  }
  for (final activity in activities) {
    if (activity.duration < 0) {
      return Calculation.invalid('活动「${activity.name}」工期不能为负数。');
    }
  }
  final names = {for (final a in activities) a.name};
  if (names.length != activities.length) {
    return Calculation.invalid('活动名称不能重复。');
  }
  for (final a in activities) {
    for (final p in a.predecessors) {
      if (!names.contains(p)) {
        return Calculation.invalid('活动「${a.name}」的前置活动「$p」不存在。');
      }
    }
  }
  // 拓扑排序（Kahn）。
  final indegree = <String, int>{
    for (final a in activities) a.name: a.predecessors.length,
  };
  final successors = <String, List<String>>{
    for (final a in activities) a.name: <String>[],
  };
  for (final a in activities) {
    for (final p in a.predecessors) {
      successors[p]!.add(a.name);
    }
  }
  final queue = <String>[
    for (final entry in indegree.entries)
      if (entry.value == 0) entry.key,
  ];
  final order = <String>[];
  while (queue.isNotEmpty) {
    final current = queue.removeAt(0);
    order.add(current);
    for (final next in successors[current]!) {
      indegree[next] = indegree[next]! - 1;
      if (indegree[next] == 0) queue.add(next);
    }
  }
  if (order.length != activities.length) {
    return Calculation.invalid('活动之间存在循环依赖，无法计算关键路径。');
  }

  final byName = {for (final a in activities) a.name: a};
  final es = <String, double>{};
  final ef = <String, double>{};
  for (final name in order) {
    final a = byName[name]!;
    final start = a.predecessors.isEmpty
        ? 0.0
        : a.predecessors.map((p) => ef[p] ?? 0).reduce((x, y) => x > y ? x : y);
    es[name] = start;
    ef[name] = start + a.duration;
  }
  final projectDuration = ef.values.reduce((x, y) => x > y ? x : y);

  final lf = <String, double>{};
  final ls = <String, double>{};
  for (final name in order.reversed) {
    final a = byName[name]!;
    final finish = successors[name]!.isEmpty
        ? projectDuration
        : successors[name]!.map((s) => ls[s] ?? projectDuration)
            .reduce((x, y) => x < y ? x : y);
    lf[name] = finish;
    ls[name] = finish - a.duration;
  }

  final results = <ResultLine>[];
  final critical = <String>[];
  for (final a in activities) {
    final totalFloat = ls[a.name]! - es[a.name]!;
    final isCritical = totalFloat.abs() < 1e-9;
    if (isCritical) critical.add(a.name);
    results.add(ResultLine(
      a.name,
      '总时差 ${_fmt(totalFloat)}',
      note: 'ES=${_fmt(es[a.name]!)} EF=${_fmt(ef[a.name]!)} '
          'LS=${_fmt(ls[a.name]!)} LF=${_fmt(lf[a.name]!)}'
          '${isCritical ? ' · 关键活动' : ''}',
      emphasis: isCritical,
    ));
  }
  results.insert(
      0,
      ResultLine('项目总工期', _fmt(projectDuration),
          note: '关键路径长度', emphasis: true));
  results.insert(1, ResultLine('关键路径', critical.join(' → '),
      note: '${critical.length} 项关键活动'));

  return Calculation(
    title: '关键路径法（CPM）',
    results: results,
    formula: '前向：ES = max(前置 EF)，EF = ES + 工期；'
        '后向：LF = min(后继 LS)，LS = LF − 工期；总时差 = LS − ES',
    interpretation: '项目总工期为 ${_fmt(projectDuration)}，'
        '关键路径为 ${critical.join(' → ')}。'
        '关键活动总时差为 0，任何延误都会直接推迟项目完工。',
    advice: '压缩工期只能从关键路径入手：优先选择增加成本最少的活动进行赶工，'
        '或把可并行的串行活动改为快速跟进（需评估返工风险）。'
        '非关键活动有时差，可适当调配资源支持关键活动；'
        '但当时差被消耗殆尽时，它会变成新的关键活动，需持续监控。',
  );
}

/// 成本偏差与进度偏差的简化分析（输入百分比与金额）。
Calculation calculateVariance({
  required double budget,
  required double plannedPercent,
  required double actualPercent,
  required double actualCost,
}) {
  if (budget <= 0 || plannedPercent < 0 || plannedPercent > 100 ||
      actualPercent < 0 || actualPercent > 100 || actualCost < 0) {
    return Calculation.invalid('预算需大于 0；百分比需在 0~100 之间；实际成本不能为负。');
  }
  final pv = budget * plannedPercent / 100;
  final ev = budget * actualPercent / 100;
  return calculateEvm(
    bac: budget,
    pv: pv,
    ev: ev,
    ac: actualCost,
  );
}
