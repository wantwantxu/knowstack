/// 知识模块：技术面试 / 项目管理与实战 / PMP / 软考高项。
enum Module {
  tech,
  pm,
  pmp,
  ruankao;

  String get label => switch (this) {
    Module.tech => '技术面试',
    Module.pm => '项目管理',
    Module.pmp => 'PMP',
    Module.ruankao => '软考高项',
  };
}

enum QuestionType {
  recall,
  single,
  multiple,
  judge,
  scenario;

  bool get isChoice =>
      this == QuestionType.single ||
      this == QuestionType.multiple ||
      this == QuestionType.judge;

  String get label => switch (this) {
    QuestionType.recall => '背题',
    QuestionType.single => '单选',
    QuestionType.multiple => '多选',
    QuestionType.judge => '判断',
    QuestionType.scenario => '场景',
  };
}

enum SourceType {
  publicRepo,
  publicCommunity,
  officialDoc,
  original,
  aiGenerated,
  officialExam;

  String get label => switch (this) {
    SourceType.publicRepo => '公开仓库整理',
    SourceType.publicCommunity => '技术社区',
    SourceType.officialDoc => '官方文档',
    SourceType.original => '原创',
    SourceType.aiGenerated => 'AI 生成',
    SourceType.officialExam => '官方真题',
  };
}

enum ReviewStatus {
  pending,
  verified,
  disputed;

  String get label => switch (this) {
    ReviewStatus.pending => '待核验',
    ReviewStatus.verified => '已核验',
    ReviewStatus.disputed => '有争议',
  };
}

/// 题目难度等级：1-5 对应入门/基础/进阶/困难/专家。
extension DifficultyExt on int {
  String get difficultyLabel => switch (this) {
        1 => '入门',
        2 => '基础',
        3 => '进阶',
        4 => '困难',
        5 => '专家',
        _ => '进阶',
      };

  /// 用于筛选时展示的简短标签。
  String get difficultyShortLabel => '$this·$difficultyLabel';
}

const List<int> kDifficultyLevels = [1, 2, 3, 4, 5];

/// 背题后的掌握程度，同时作为间隔重复算法的输入。
enum MasteryLevel {
  none,
  unfamiliar,
  basic,
  mastered;

  String get label => switch (this) {
    MasteryLevel.none => '完全不会',
    MasteryLevel.unfamiliar => '不太熟悉',
    MasteryLevel.basic => '基本掌握',
    MasteryLevel.mastered => '完全掌握',
  };

  /// SM-2 的 quality 取值（0-5）。
  int get quality => switch (this) {
    MasteryLevel.none => 1,
    MasteryLevel.unfamiliar => 3,
    MasteryLevel.basic => 4,
    MasteryLevel.mastered => 5,
  };
}

enum StudyMode {
  recall,
  choice,
  scenario,
  exam;

  String get label => switch (this) {
    StudyMode.recall => '背题',
    StudyMode.choice => '选择题',
    StudyMode.scenario => '场景训练',
    StudyMode.exam => '模拟考试',
  };
}
