import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/repositories/question_repository.dart';
import '../../domain/repositories/study_repository.dart';
import '../../domain/repositories/template_repository.dart';
import '../../domain/services/question_bank_importer.dart';
import '../../domain/services/spaced_repetition.dart';
import '../../infrastructure/backup/drift_backup_service.dart';
import '../../infrastructure/database/app_database.dart';
import '../../infrastructure/question_bank/drift_question_bank_importer.dart';
import '../../infrastructure/repositories/drift_question_repository.dart';
import '../../infrastructure/repositories/drift_study_repository.dart';
import '../../infrastructure/repositories/drift_template_repository.dart';

/// 在 `main` 中用已初始化的实例覆盖。
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider 未初始化'),
);

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final dioProvider = Provider<Dio>((ref) => Dio());

final questionRepositoryProvider = Provider<QuestionRepository>(
  (ref) => DriftQuestionRepository(ref.watch(databaseProvider)),
);

final studyRepositoryProvider = Provider<StudyRepository>(
  (ref) => DriftStudyRepository(ref.watch(databaseProvider)),
);

final templateRepositoryProvider = Provider<TemplateRepository>(
  (ref) => DriftTemplateRepository(ref.watch(databaseProvider)),
);

final importerProvider = Provider<QuestionBankImporter>(
  (ref) => DriftQuestionBankImporter(
    database: ref.watch(databaseProvider),
    assets: rootBundle,
    dio: ref.watch(dioProvider),
  ),
);

final spacedRepetitionProvider = Provider<SpacedRepetition>(
  (ref) => const SpacedRepetition(),
);

final backupServiceProvider = Provider<DriftBackupService>(
  (ref) => DriftBackupService(ref.watch(databaseProvider)),
);

/// 启动时导入内置题库（按 manifest version 增量）。
final bootstrapProvider = FutureProvider<ImportResult>(
  // Web/桌面首次进入时按 manifest 纠偏；题量异常会自动 force。
  (ref) => ref.watch(importerProvider).importBundled(),
);
