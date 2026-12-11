import 'dart:convert';

import 'package:drift/drift.dart';

import '../../domain/entities/enums.dart';
import '../../domain/entities/study.dart';
import '../../domain/repositories/study_repository.dart';
import '../database/app_database.dart';
import '../database/mappers.dart';

class DriftStudyRepository implements StudyRepository {
  DriftStudyRepository(this._db);

  final AppDatabase _db;

  @override
  Future<QuestionProgress> progressOf(String questionId) async {
    final row = await (_db.select(_db.questionProgresses)
          ..where((t) => t.questionId.equals(questionId)))
        .getSingleOrNull();
    return row == null
        ? QuestionProgress(questionId: questionId)
        : progressFromRow(row);
  }

  @override
  Future<Map<String, QuestionProgress>> progressOfAll(
    List<String> questionIds,
  ) async {
    if (questionIds.isEmpty) return const {};
    final rows = await (_db.select(_db.questionProgresses)
          ..where((t) => t.questionId.isIn(questionIds)))
        .get();
    return {
      for (final row in rows) row.questionId: progressFromRow(row),
    };
  }

  @override
  Future<void> saveProgress(QuestionProgress progress) async {
    await _db
        .into(_db.questionProgresses)
        .insertOnConflictUpdate(progressToCompanion(progress));
  }

  @override
  Future<void> setFavorite(String questionId, bool value) async {
    final current = await progressOf(questionId);
    await saveProgress(current.copyWith(isFavorite: value));
  }

  @override
  Future<void> removeFromWrongBook(String questionId) async {
    final current = await progressOf(questionId);
    await saveProgress(current.copyWith(inWrongBook: false));
  }

  @override
  Future<void> recordStudy({
    required String questionId,
    required StudyMode mode,
    required int durationSeconds,
    bool? isCorrect,
    List<String> selectedKeys = const [],
    int? sessionId,
  }) async {
    await _db.into(_db.studyRecords).insert(
      StudyRecordsCompanion.insert(
        questionId: questionId,
        mode: mode.name,
        studiedAt: DateTime.now().millisecondsSinceEpoch,
        isCorrect: Value(isCorrect),
        selectedKeysJson: Value(_encode(selectedKeys)),
        durationSeconds: Value(durationSeconds),
        sessionId: Value(sessionId),
      ),
    );
  }

  @override
  Future<int> startSession({
    required StudyMode mode,
    required String scope,
    required String title,
  }) {
    return _db
        .into(_db.studySessions)
        .insert(
          StudySessionsCompanion.insert(
            mode: mode.name,
            scope: scope,
            title: title,
            startedAt: DateTime.now().millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<void> endSession(
    int sessionId, {
    required int totalQuestions,
    required int correctCount,
  }) async {
    await (_db.update(_db.studySessions)
          ..where((t) => t.id.equals(sessionId)))
        .write(
      StudySessionsCompanion(
        endedAt: Value(DateTime.now().millisecondsSinceEpoch),
        totalQuestions: Value(totalQuestions),
        correctCount: Value(correctCount),
      ),
    );
  }

  @override
  Future<List<StudySession>> recentSessions({int limit = 20}) async {
    final rows = await (_db.select(_db.studySessions)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)])
          ..limit(limit))
        .get();
    return rows.map(sessionFromRow).toList(growable: false);
  }

  @override
  Future<StudyStats> stats() async {
    final now = DateTime.now();
    final startOfToday = DateTime(now.year, now.month, now.day);
    final todayMillis = startOfToday.millisecondsSinceEpoch;
    final nowMillis = now.millisecondsSinceEpoch;

    final totalQuestions = await _countQuestions();
    final progressCounts = await _progressCounts(nowMillis);
    final todayCounts = await _todayCounts(todayMillis);
    final seconds = await _durationSeconds(todayMillis);
    final categoryTotal = await _categoryTotals();
    final categoryStudied = await _categoryStudied();

    return StudyStats(
      totalQuestions: totalQuestions,
      studiedQuestions: progressCounts.studied,
      masteredQuestions: progressCounts.mastered,
      dueCount: progressCounts.due,
      wrongCount: progressCounts.wrong,
      favoriteCount: progressCounts.favorite,
      todayStudied: todayCounts.total,
      todayCorrect: todayCounts.correct,
      todayRecallCount: todayCounts.recall,
      todayChoiceCount: todayCounts.choice,
      todaySeconds: seconds.today,
      totalSeconds: seconds.total,
      streakDays: await _streakDays(),
      categoryStudied: categoryStudied,
      categoryTotal: categoryTotal,
    );
  }

  Future<int> _countQuestions() async {
    final countExp = _db.questions.id.count();
    final row = await (_db.selectOnly(_db.questions)..addColumns([countExp]))
        .getSingle();
    return row.read(countExp) ?? 0;
  }

  Future<_ProgressCounts> _progressCounts(int nowMillis) async {
    final rows = await _db.customSelect(
      '''
      SELECT
        SUM(CASE WHEN last_studied_at IS NOT NULL THEN 1 ELSE 0 END) AS studied,
        SUM(CASE WHEN mastery = 'mastered' THEN 1 ELSE 0 END) AS mastered,
        SUM(CASE WHEN next_review_at IS NOT NULL AND next_review_at <= ?1 THEN 1 ELSE 0 END) AS due,
        SUM(CASE WHEN in_wrong_book = 1 THEN 1 ELSE 0 END) AS wrong,
        SUM(CASE WHEN is_favorite = 1 THEN 1 ELSE 0 END) AS favorite
      FROM question_progresses
      ''',
      variables: [Variable.withInt(nowMillis)],
      readsFrom: {_db.questionProgresses},
    ).get();

    final row = rows.first;
    return _ProgressCounts(
      studied: row.read<int?>('studied') ?? 0,
      mastered: row.read<int?>('mastered') ?? 0,
      due: row.read<int?>('due') ?? 0,
      wrong: row.read<int?>('wrong') ?? 0,
      favorite: row.read<int?>('favorite') ?? 0,
    );
  }

  Future<_TodayCounts> _todayCounts(int todayMillis) async {
    final rows = await _db.customSelect(
      '''
      SELECT
        COUNT(*) AS total,
        SUM(CASE WHEN is_correct = 1 THEN 1 ELSE 0 END) AS correct,
        SUM(CASE WHEN mode = 'recall' THEN 1 ELSE 0 END) AS recall,
        SUM(CASE WHEN mode = 'choice' THEN 1 ELSE 0 END) AS choice
      FROM study_records
      WHERE studied_at >= ?1
      ''',
      variables: [Variable.withInt(todayMillis)],
      readsFrom: {_db.studyRecords},
    ).get();

    final row = rows.first;
    return _TodayCounts(
      total: row.read<int?>('total') ?? 0,
      correct: row.read<int?>('correct') ?? 0,
      recall: row.read<int?>('recall') ?? 0,
      choice: row.read<int?>('choice') ?? 0,
    );
  }

  Future<({int today, int total})> _durationSeconds(int todayMillis) async {
    final rows = await _db.customSelect(
      '''
      SELECT
        SUM(CASE WHEN studied_at >= ?1 THEN duration_seconds ELSE 0 END) AS today,
        SUM(duration_seconds) AS total
      FROM study_records
      ''',
      variables: [Variable.withInt(todayMillis)],
      readsFrom: {_db.studyRecords},
    ).get();

    final row = rows.first;
    return (
      today: row.read<int?>('today') ?? 0,
      total: row.read<int?>('total') ?? 0,
    );
  }

  Future<Map<String, int>> _categoryTotals() async {
    final countExp = _db.questions.id.count();
    final rows = await (_db.selectOnly(_db.questions)
          ..addColumns([_db.questions.categoryId, countExp])
          ..groupBy([_db.questions.categoryId]))
        .get();
    return {
      for (final row in rows)
        row.read(_db.questions.categoryId)!: row.read(countExp) ?? 0,
    };
  }

  Future<Map<String, int>> _categoryStudied() async {
    final countExp = _db.questionProgresses.questionId.count();
    final rows = await (_db.selectOnly(_db.questionProgresses)
          ..join([
            innerJoin(
              _db.questions,
              _db.questions.id.equalsExp(_db.questionProgresses.questionId),
            ),
          ])
          ..addColumns([_db.questions.categoryId, countExp])
          ..where(_db.questionProgresses.lastStudiedAt.isNotNull())
          ..groupBy([_db.questions.categoryId]))
        .get();
    return {
      for (final row in rows)
        row.read(_db.questions.categoryId)!: row.read(countExp) ?? 0,
    };
  }

  Future<int> _streakDays() async {
    final rows = await _db.customSelect(
      '''
      SELECT DISTINCT strftime('%Y-%m-%d', studied_at / 1000, 'unixepoch', 'localtime') AS day
      FROM study_records
      ''',
      readsFrom: {_db.studyRecords},
    ).get();

    final days = <DateTime>{};
    for (final row in rows) {
      final value = row.read<String?>('day');
      if (value == null) continue;
      final parsed = DateTime.tryParse(value);
      if (parsed != null) days.add(DateTime(parsed.year, parsed.month, parsed.day));
    }
    if (days.isEmpty) return 0;

    final now = DateTime.now();
    var cursor = DateTime(now.year, now.month, now.day);
    if (!days.contains(cursor)) {
      cursor = cursor.subtract(const Duration(days: 1));
      if (!days.contains(cursor)) return 0;
    }

    var streak = 0;
    while (days.contains(cursor)) {
      streak += 1;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  static String _encode(List<String> values) => jsonEncode(values);
}

class _ProgressCounts {
  const _ProgressCounts({
    required this.studied,
    required this.mastered,
    required this.due,
    required this.wrong,
    required this.favorite,
  });

  final int studied;
  final int mastered;
  final int due;
  final int wrong;
  final int favorite;
}

class _TodayCounts {
  const _TodayCounts({
    required this.total,
    required this.correct,
    required this.recall,
    required this.choice,
  });

  final int total;
  final int correct;
  final int recall;
  final int choice;
}
