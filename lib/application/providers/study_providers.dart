import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/study.dart';
import 'core_providers.dart';

final questionProgressProvider =
    FutureProvider.family<QuestionProgress, String>(
  (ref, questionId) =>
      ref.watch(studyRepositoryProvider).progressOf(questionId),
);

final statsProvider = FutureProvider<StudyStats>(
  (ref) => ref.watch(studyRepositoryProvider).stats(),
);

final recentSessionsProvider = FutureProvider<List<StudySession>>(
  (ref) => ref.watch(studyRepositoryProvider).recentSessions(),
);
