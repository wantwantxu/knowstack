import '../entities/enums.dart';
import '../entities/study.dart';

/// SM-2 间隔重复算法：背题掌握程度与选择题对错都会重排下次复习时间。
class SpacedRepetition {
  const SpacedRepetition();

  static const double minEaseFactor = 1.3;

  QuestionProgress review(
    QuestionProgress current,
    MasteryLevel level, {
    DateTime? now,
  }) {
    final at = now ?? DateTime.now();
    final quality = level.quality;

    var repetitions = current.repetitions;
    var intervalDays = current.intervalDays;

    if (quality >= 3) {
      if (repetitions == 0) {
        intervalDays = 1;
      } else if (repetitions == 1) {
        intervalDays = 6;
      } else {
        intervalDays = (intervalDays * current.easeFactor).round();
      }
      repetitions += 1;
    } else {
      repetitions = 0;
      intervalDays = 1;
    }

    final delta = 0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02);
    final easeFactor =
        (current.easeFactor + delta).clamp(minEaseFactor, double.infinity);

    return current.copyWith(
      mastery: level,
      easeFactor: easeFactor,
      intervalDays: intervalDays,
      repetitions: repetitions,
      lastReviewedAt: at,
      lastStudiedAt: at,
      nextReviewAt: at.add(Duration(days: intervalDays)),
    );
  }

  /// 选择题作答：答错进错题本，连续答对两次移出。
  QuestionProgress recordChoice(
    QuestionProgress current, {
    required bool isCorrect,
    DateTime? now,
  }) {
    final at = now ?? DateTime.now();
    final reviewed = review(
      current,
      isCorrect ? MasteryLevel.basic : MasteryLevel.none,
      now: at,
    );

    var inWrongBook = current.inWrongBook;
    if (!isCorrect) {
      inWrongBook = true;
    } else if (reviewed.repetitions >= 2) {
      inWrongBook = false;
    }

    return reviewed.copyWith(
      correctCount: current.correctCount + (isCorrect ? 1 : 0),
      wrongCount: current.wrongCount + (isCorrect ? 0 : 1),
      inWrongBook: inWrongBook,
    );
  }
}
