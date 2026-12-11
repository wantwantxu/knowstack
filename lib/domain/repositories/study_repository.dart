import '../entities/enums.dart';
import '../entities/study.dart';

abstract interface class StudyRepository {
  Future<QuestionProgress> progressOf(String questionId);

  Future<Map<String, QuestionProgress>> progressOfAll(List<String> questionIds);

  Future<void> saveProgress(QuestionProgress progress);

  Future<void> setFavorite(String questionId, bool value);

  Future<void> removeFromWrongBook(String questionId);

  Future<void> recordStudy({
    required String questionId,
    required StudyMode mode,
    required int durationSeconds,
    bool? isCorrect,
    List<String> selectedKeys = const [],
    int? sessionId,
  });

  Future<int> startSession({
    required StudyMode mode,
    required String scope,
    required String title,
  });

  Future<void> endSession(
    int sessionId, {
    required int totalQuestions,
    required int correctCount,
  });

  Future<List<StudySession>> recentSessions({int limit = 20});

  Future<StudyStats> stats();
}
