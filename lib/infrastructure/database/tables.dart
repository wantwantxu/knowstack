import 'package:drift/drift.dart';

@DataClassName('CategoryRow')
class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get module => text()();
  TextColumn get parentId => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  TextColumn get icon => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@TableIndex(name: 'questions_category_idx', columns: {#categoryId})
@TableIndex(name: 'questions_type_idx', columns: {#questionType})
@DataClassName('QuestionRow')
class Questions extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get categoryId => text()();
  TextColumn get subCategoryId => text().nullable()();
  TextColumn get knowledgePoint => text().nullable()();
  TextColumn get questionType => text()();
  IntColumn get difficulty => integer().withDefault(const Constant(3))();
  IntColumn get frequency => integer().withDefault(const Constant(3))();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get question => text()();
  TextColumn get optionsJson => text().withDefault(const Constant('[]'))();
  TextColumn get answerText => text().nullable()();
  TextColumn get answerKeysJson => text().withDefault(const Constant('[]'))();
  TextColumn get analysis => text().nullable()();
  TextColumn get keyPointsJson => text().withDefault(const Constant('[]'))();
  TextColumn get mnemonic => text().nullable()();
  TextColumn get interviewAnswer => text().nullable()();
  TextColumn get code => text().nullable()();
  TextColumn get scenarioBackground => text().nullable()();
  TextColumn get recommendedSolution => text().nullable()();
  TextColumn get theoryReference => text().nullable()();
  TextColumn get relatedQuestionsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get sourceName => text()();
  TextColumn get sourceUrl => text().nullable()();
  TextColumn get sourceType => text()();
  TextColumn get applicableVersion => text().nullable()();
  TextColumn get sourceDate => text().nullable()();
  TextColumn get verifiedAt => text().nullable()();
  TextColumn get reviewStatus => text()();
  TextColumn get projectType => text().nullable()();
  TextColumn get projectScale => text().nullable()();
  TextColumn get projectStage => text().nullable()();
  TextColumn get constraints => text().nullable()();
  TextColumn get projectRoles => text().nullable()();
  TextColumn get expectedActions => text().nullable()();
  TextColumn get managementDomain => text().nullable()();
  TextColumn get riskAnalysis => text().nullable()();
  TextColumn get practicalTips => text().nullable()();
  TextColumn get packId => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@TableIndex(name: 'progress_due_idx', columns: {#nextReviewAt})
@DataClassName('ProgressRow')
class QuestionProgresses extends Table {
  TextColumn get questionId => text()();
  TextColumn get mastery => text().withDefault(const Constant('none'))();
  RealColumn get easeFactor => real().withDefault(const Constant(2.5))();
  IntColumn get intervalDays => integer().withDefault(const Constant(0))();
  IntColumn get repetitions => integer().withDefault(const Constant(0))();
  IntColumn get nextReviewAt => integer().nullable()();
  IntColumn get lastReviewedAt => integer().nullable()();
  IntColumn get correctCount => integer().withDefault(const Constant(0))();
  IntColumn get wrongCount => integer().withDefault(const Constant(0))();
  BoolColumn get isFavorite =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get inWrongBook =>
      boolean().withDefault(const Constant(false))();
  IntColumn get lastStudiedAt => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {questionId};
}

@TableIndex(name: 'records_studied_idx', columns: {#studiedAt})
@DataClassName('StudyRecordRow')
class StudyRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get questionId => text()();
  TextColumn get mode => text()();
  IntColumn get studiedAt => integer()();
  BoolColumn get isCorrect => boolean().nullable()();
  TextColumn get selectedKeysJson => text().withDefault(const Constant('[]'))();
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
  IntColumn get sessionId => integer().nullable()();
}

@DataClassName('StudySessionRow')
class StudySessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get mode => text()();
  TextColumn get scope => text()();
  TextColumn get title => text()();
  IntColumn get startedAt => integer()();
  IntColumn get endedAt => integer().nullable()();
  IntColumn get totalQuestions => integer().withDefault(const Constant(0))();
  IntColumn get correctCount => integer().withDefault(const Constant(0))();
}

@DataClassName('PackImportRow')
class PackImports extends Table {
  TextColumn get packId => text()();
  IntColumn get version => integer()();
  IntColumn get questionCount => integer()();
  IntColumn get importedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {packId};
}

/// 用户保存的项目管理模板实例（基于内置模板编辑或新建）。
@DataClassName('SavedTemplateRow')
class SavedTemplates extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get templateId => text()();
  TextColumn get title => text()();
  TextColumn get content => text()();
  IntColumn get updatedAt => integer()();
}
