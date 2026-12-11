import 'enums.dart';
import '../repositories/question_repository.dart';

/// 预设的模拟考试类型。
class ExamPreset {
  const ExamPreset({
    required this.id,
    required this.name,
    required this.description,
    required this.module,
    this.types,
    this.defaultCount = 20,
    this.defaultMinutes = 30,
  });

  final String id;
  final String name;
  final String description;
  final Module module;
  final Set<QuestionType>? types;
  final int defaultCount;
  final int defaultMinutes;
}

/// 考试只考客观题（单选/多选/判断）；场景与背题以普通练习模式训练。
const _choiceTypes = <QuestionType>{
  QuestionType.single,
  QuestionType.multiple,
  QuestionType.judge,
};

const examPresets = <ExamPreset>[
  ExamPreset(
    id: 'pmp',
    name: 'PMP 模拟考试',
    description: '情景判断、项目经理行为与计算题，覆盖 PMBOK 与敏捷。',
    module: Module.pmp,
    types: _choiceTypes,
    defaultCount: 30,
    defaultMinutes: 45,
  ),
  ExamPreset(
    id: 'ruankao',
    name: '软考高项模拟考试',
    description: '综合知识客观题，覆盖十大知识领域与信息化基础。',
    module: Module.ruankao,
    types: _choiceTypes,
    defaultCount: 30,
    defaultMinutes: 45,
  ),
  ExamPreset(
    id: 'java',
    name: 'Java 面试模拟考试',
    description: 'Java 基础、JVM、并发、Spring、数据库等选择题。',
    module: Module.tech,
    types: _choiceTypes,
    defaultCount: 30,
    defaultMinutes: 40,
  ),
  ExamPreset(
    id: 'comprehensive',
    name: '综合技术面试',
    description: '跨技术栈的选择题综合测验。',
    module: Module.tech,
    types: _choiceTypes,
    defaultCount: 40,
    defaultMinutes: 50,
  ),
];

/// 一次考试的配置（在页面间传递）。
class ExamConfig {
  const ExamConfig({
    required this.presetId,
    required this.title,
    required this.query,
    required this.questionCount,
    required this.minutes,
  });

  final String presetId;
  final String title;
  final QuestionQuery query;
  final int questionCount;
  final int minutes;
}

/// 单题作答记录（含报告所需的题目元信息快照）。
class ExamAnswer {
  const ExamAnswer({
    required this.questionId,
    required this.title,
    required this.knowledgePoint,
    required this.selected,
    required this.correctKeys,
    required this.isCorrect,
  });

  final String questionId;
  final String title;
  final String? knowledgePoint;
  final List<String> selected;
  final List<String> correctKeys;
  final bool isCorrect;
}

/// 考试结果分析报告。
class ExamReport {
  const ExamReport({
    required this.title,
    required this.answers,
    required this.durationSeconds,
  });

  final String title;
  final List<ExamAnswer> answers;
  final int durationSeconds;

  int get total => answers.length;
  int get correct => answers.where((a) => a.isCorrect).length;
  int get wrong => total - correct;
  double get accuracy => total == 0 ? 0 : correct / total;

  /// 按知识点分组统计（知识点 -> (正确数, 总数)），按正确率升序（最薄弱在前）。
  List<PointStat> get weakestPoints {
    final map = <String, PointStat>{};
    for (final answer in answers) {
      final point = answer.knowledgePoint ?? '未分类';
      final current = map.putIfAbsent(point, () => PointStat(point));
      current.total++;
      if (answer.isCorrect) current.correct++;
    }
    final list = map.values.toList()
      ..sort((a, b) => (a.correct / a.total).compareTo(b.correct / b.total));
    return list;
  }
}

/// 某知识点的答题统计。
class PointStat {
  PointStat(this.point);

  final String point;
  int correct = 0;
  int total = 0;
}
