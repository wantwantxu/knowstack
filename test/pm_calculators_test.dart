import 'package:flutter_test/flutter_test.dart';
import 'package:knowstack/domain/services/pm_calculators.dart';

void main() {
  group('挣值管理 EVM', () {
    test('题例：预算100万，计划50%，实际40%，支出60万', () {
      // PV=50, EV=40, AC=60
      final result = calculateEvm(bac: 100, pv: 50, ev: 40, ac: 60);
      expect(result.isValid, isTrue);
      final values = {for (final r in result.results) r.label: r.value};
      expect(values['CV 成本偏差'], '-20');
      expect(values['SV 进度偏差'], '-10');
      expect(values['CPI 成本绩效指数'], '0.67');
      expect(values['SPI 进度绩效指数'], '0.8');
      // typical: EAC = BAC/CPI = 100/(40/60) = 150
      expect(values['EAC 完工估算'], '150');
      expect(values['ETC 完工尚需成本'], '90');
      expect(values['VAC 完工偏差'], '-50');
      // TCPI = (100-40)/(100-60) = 1.5
      expect(values['TCPI 完工尚需绩效指数'], '1.5');
    });

    test('atypical 与 both 模式', () {
      final atypical = calculateEvm(
          bac: 100, pv: 50, ev: 40, ac: 60, eacMethod: 'atypical');
      // EAC = AC + (BAC - EV) = 60 + (100-40) = 120
      expect(
          atypical.results.firstWhere((r) => r.label == 'EAC 完工估算').value,
          '120');
      final both = calculateEvm(
          bac: 100, pv: 50, ev: 40, ac: 60, eacMethod: 'both');
      // EAC = 60 + 60/(0.6667*0.8) = 60 + 112.5 = 172.5
      expect(
          both.results.firstWhere((r) => r.label == 'EAC 完工估算').value,
          '172.5');
    });

    test('进度与成本均提前', () {
      final result = calculateEvm(bac: 200, pv: 80, ev: 100, ac: 90);
      final values = {for (final r in result.results) r.label: r.value};
      expect(values['CV 成本偏差'], '10');
      expect(values['SV 进度偏差'], '20');
      expect(values['CPI 成本绩效指数'], '1.11');
      expect(values['SPI 进度绩效指数'], '1.25');
    });
  });

  group('PERT 三点估算', () {
    test('标准公式', () {
      // O=6, M=10, P=20 → Te=(6+40+20)/6=11, σ=(20-6)/6≈2.33
      final result = calculatePert(optimistic: 6, mostLikely: 10, pessimistic: 20);
      final values = {for (final r in result.results) r.label: r.value};
      expect(values['期望值 Te'], '11');
      expect(values['标准差 σ'], '2.33');
      expect(values['方差 σ²'], '5.44');
    });
  });

  group('沟通渠道', () {
    test('5 人团队 10 条渠道', () {
      final result = calculateChannels(5);
      expect(
          result.results.firstWhere((r) => r.label == '潜在沟通渠道').value,
          '10 条');
    });
  });

  group('EMV', () {
    test('概率 × 影响求和', () {
      final result = calculateEmv([
        {'probability': 0.3, 'impact': 100000},
        {'probability': 0.2, 'impact': 50000},
      ]);
      // 30000 + 10000 = 40000
      expect(result.results.last.value, '40000');
    });
  });

  group('关键路径 CPM', () {
    test('经典网络：A→B→D 与 A→C→D', () {
      final result = calculateCriticalPath([
        const CpmActivity(name: 'A', duration: 3),
        const CpmActivity(name: 'B', duration: 4, predecessors: ['A']),
        const CpmActivity(name: 'C', duration: 2, predecessors: ['A']),
        const CpmActivity(name: 'D', duration: 5, predecessors: ['B', 'C']),
      ]);
      expect(result.isValid, isTrue);
      final values = {for (final r in result.results) r.label: r.value};
      expect(values['项目总工期'], '12'); // A(3)+B(4)+D(5)
      expect(values['关键路径'], 'A → B → D');
    });

    test('循环依赖报错', () {
      final result = calculateCriticalPath([
        const CpmActivity(name: 'A', duration: 1, predecessors: ['B']),
        const CpmActivity(name: 'B', duration: 1, predecessors: ['A']),
      ]);
      expect(result.isValid, isFalse);
    });
  });
}
