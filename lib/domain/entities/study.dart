import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'study.freezed.dart';

/// 单道题的学习状态，驱动间隔重复复习与错题本。
@freezed
abstract class QuestionProgress with _$QuestionProgress {
  const factory QuestionProgress({
    required String questionId,
    @Default(MasteryLevel.none) MasteryLevel mastery,
    @Default(2.5) double easeFactor,
    @Default(0) int intervalDays,
    @Default(0) int repetitions,
    DateTime? nextReviewAt,
    DateTime? lastReviewedAt,
    @Default(0) int correctCount,
    @Default(0) int wrongCount,
    @Default(false) bool isFavorite,
    @Default(false) bool inWrongBook,
    DateTime? lastStudiedAt,
  }) = _QuestionProgress;

  const QuestionProgress._();

  bool get isDue {
    final next = nextReviewAt;
    if (next == null) return false;
    return !next.isAfter(DateTime.now());
  }
}

@freezed
abstract class StudyRecord with _$StudyRecord {
  const factory StudyRecord({
    required int id,
    required String questionId,
    required StudyMode mode,
    required DateTime studiedAt,
    bool? isCorrect,
    @Default(<String>[]) List<String> selectedKeys,
    @Default(0) int durationSeconds,
    int? sessionId,
  }) = _StudyRecord;
}

@freezed
abstract class StudySession with _$StudySession {
  const factory StudySession({
    required int id,
    required StudyMode mode,
    required String scope,
    required String title,
    required DateTime startedAt,
    DateTime? endedAt,
    @Default(0) int totalQuestions,
    @Default(0) int correctCount,
  }) = _StudySession;
}

/// 首页与学习中心使用的聚合统计。
@freezed
abstract class StudyStats with _$StudyStats {
  const factory StudyStats({
    @Default(0) int totalQuestions,
    @Default(0) int studiedQuestions,
    @Default(0) int masteredQuestions,
    @Default(0) int dueCount,
    @Default(0) int wrongCount,
    @Default(0) int favoriteCount,
    @Default(0) int todayStudied,
    @Default(0) int todayCorrect,
    @Default(0) int todayRecallCount,
    @Default(0) int todayChoiceCount,
    @Default(0) int todaySeconds,
    @Default(0) int totalSeconds,
    @Default(0) int streakDays,
    @Default(<String, int>{}) Map<String, int> categoryStudied,
    @Default(<String, int>{}) Map<String, int> categoryTotal,
  }) = _StudyStats;

  const StudyStats._();

  double get todayAccuracy =>
      todayStudied == 0 ? 0 : todayCorrect / todayStudied;

  double get overallProgress =>
      totalQuestions == 0 ? 0 : studiedQuestions / totalQuestions;
}
