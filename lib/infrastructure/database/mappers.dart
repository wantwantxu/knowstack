import 'dart:convert';

import 'package:drift/drift.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/question.dart';
import '../../domain/entities/study.dart';
import 'app_database.dart';

T enumByName<T extends Enum>(List<T> values, String name, T fallback) {
  for (final value in values) {
    if (value.name == name) return value;
  }
  return fallback;
}

List<String> decodeStringList(String source) {
  try {
    final decoded = jsonDecode(source);
    if (decoded is List) {
      return decoded.map((e) => '$e').toList(growable: false);
    }
  } on FormatException {
    // 数据库里存了非法 JSON 时按空数组处理，避免整页崩溃。
  }
  return const [];
}

List<QuestionOption> decodeOptions(String source) {
  try {
    final decoded = jsonDecode(source);
    if (decoded is List) {
      return decoded
          .whereType<Map<String, Object?>>()
          .map(QuestionOption.fromJson)
          .toList(growable: false);
    }
  } on FormatException {
    // 同上。
  }
  return const [];
}

DateTime? _dateFromMillis(int? millis) =>
    millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);

int? _millisFromDate(DateTime? date) => date?.millisecondsSinceEpoch;

Category categoryFromRow(CategoryRow row) => Category(
  id: row.id,
  name: row.name,
  module: enumByName(Module.values, row.module, Module.tech),
  parentId: row.parentId,
  order: row.sortOrder,
  icon: row.icon,
);

CategoriesCompanion categoryToCompanion(Category category) =>
    CategoriesCompanion.insert(
      id: category.id,
      name: category.name,
      module: category.module.name,
      parentId: Value(category.parentId),
      sortOrder: Value(category.order),
      icon: Value(category.icon),
    );

Question questionFromRow(QuestionRow row) => Question(
  id: row.id,
  title: row.title,
  categoryId: row.categoryId,
  subCategoryId: row.subCategoryId,
  knowledgePoint: row.knowledgePoint,
  questionType: enumByName(
    QuestionType.values,
    row.questionType,
    QuestionType.recall,
  ),
  difficulty: row.difficulty,
  frequency: row.frequency,
  tags: decodeStringList(row.tagsJson),
  question: row.question,
  options: decodeOptions(row.optionsJson),
  answer: QuestionAnswer(text: row.answerText, keys: decodeStringList(row.answerKeysJson)),
  analysis: row.analysis,
  keyPoints: decodeStringList(row.keyPointsJson),
  mnemonic: row.mnemonic,
  interviewAnswer: row.interviewAnswer,
  code: row.code,
  scenarioBackground: row.scenarioBackground,
  recommendedSolution: row.recommendedSolution,
  theoryReference: row.theoryReference,
  relatedQuestions: decodeStringList(row.relatedQuestionsJson),
  sourceName: row.sourceName,
  sourceUrl: row.sourceUrl,
  sourceType: enumByName(
    SourceType.values,
    row.sourceType,
    SourceType.publicRepo,
  ),
  applicableVersion: row.applicableVersion,
  sourceDate: row.sourceDate,
  verifiedAt: row.verifiedAt,
  reviewStatus: enumByName(
    ReviewStatus.values,
    row.reviewStatus,
    ReviewStatus.pending,
  ),
  projectType: row.projectType,
  projectScale: row.projectScale,
  projectStage: row.projectStage,
  constraints: row.constraints,
  projectRoles: row.projectRoles,
  expectedActions: row.expectedActions,
  managementDomain: row.managementDomain,
  riskAnalysis: row.riskAnalysis,
  practicalTips: row.practicalTips,
  packId: row.packId,
);

QuestionsCompanion questionToCompanion(Question question) =>
    QuestionsCompanion.insert(
      id: question.id,
      title: question.title,
      categoryId: question.categoryId,
      subCategoryId: Value(question.subCategoryId),
      knowledgePoint: Value(question.knowledgePoint),
      questionType: question.questionType.name,
      difficulty: Value(question.difficulty),
      frequency: Value(question.frequency),
      tagsJson: Value(jsonEncode(question.tags)),
      question: question.question,
      optionsJson: Value(
        jsonEncode(question.options.map((e) => e.toJson()).toList()),
      ),
      answerText: Value(question.answer.text),
      answerKeysJson: Value(jsonEncode(question.answer.keys)),
      analysis: Value(question.analysis),
      keyPointsJson: Value(jsonEncode(question.keyPoints)),
      mnemonic: Value(question.mnemonic),
      interviewAnswer: Value(question.interviewAnswer),
      code: Value(question.code),
      scenarioBackground: Value(question.scenarioBackground),
      recommendedSolution: Value(question.recommendedSolution),
      theoryReference: Value(question.theoryReference),
      relatedQuestionsJson: Value(jsonEncode(question.relatedQuestions)),
      sourceName: question.sourceName,
      sourceUrl: Value(question.sourceUrl),
      sourceType: question.sourceType.name,
      applicableVersion: Value(question.applicableVersion),
      sourceDate: Value(question.sourceDate),
      verifiedAt: Value(question.verifiedAt),
      reviewStatus: question.reviewStatus.name,
      projectType: Value(question.projectType),
      projectScale: Value(question.projectScale),
      projectStage: Value(question.projectStage),
      constraints: Value(question.constraints),
      projectRoles: Value(question.projectRoles),
      expectedActions: Value(question.expectedActions),
      managementDomain: Value(question.managementDomain),
      riskAnalysis: Value(question.riskAnalysis),
      practicalTips: Value(question.practicalTips),
      packId: question.packId,
    );

QuestionProgress progressFromRow(ProgressRow row) => QuestionProgress(
  questionId: row.questionId,
  mastery: enumByName(MasteryLevel.values, row.mastery, MasteryLevel.none),
  easeFactor: row.easeFactor,
  intervalDays: row.intervalDays,
  repetitions: row.repetitions,
  nextReviewAt: _dateFromMillis(row.nextReviewAt),
  lastReviewedAt: _dateFromMillis(row.lastReviewedAt),
  correctCount: row.correctCount,
  wrongCount: row.wrongCount,
  isFavorite: row.isFavorite,
  inWrongBook: row.inWrongBook,
  lastStudiedAt: _dateFromMillis(row.lastStudiedAt),
);

QuestionProgressesCompanion progressToCompanion(QuestionProgress progress) =>
    QuestionProgressesCompanion.insert(
      questionId: progress.questionId,
      mastery: Value(progress.mastery.name),
      easeFactor: Value(progress.easeFactor),
      intervalDays: Value(progress.intervalDays),
      repetitions: Value(progress.repetitions),
      nextReviewAt: Value(_millisFromDate(progress.nextReviewAt)),
      lastReviewedAt: Value(_millisFromDate(progress.lastReviewedAt)),
      correctCount: Value(progress.correctCount),
      wrongCount: Value(progress.wrongCount),
      isFavorite: Value(progress.isFavorite),
      inWrongBook: Value(progress.inWrongBook),
      lastStudiedAt: Value(_millisFromDate(progress.lastStudiedAt)),
    );

StudySession sessionFromRow(StudySessionRow row) => StudySession(
  id: row.id,
  mode: enumByName(StudyMode.values, row.mode, StudyMode.recall),
  scope: row.scope,
  title: row.title,
  startedAt: DateTime.fromMillisecondsSinceEpoch(row.startedAt),
  endedAt: _dateFromMillis(row.endedAt),
  totalQuestions: row.totalQuestions,
  correctCount: row.correctCount,
);
