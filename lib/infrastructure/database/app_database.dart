import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Categories,
    Questions,
    QuestionProgresses,
    StudyRecords,
    StudySessions,
    PackImports,
    SavedTemplates,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(questions, questions.mnemonic);
      }
      if (from < 3) {
        await migrator.create(savedTemplates);
      }
      if (from < 4) {
        // 清除旧换皮题与题包版本，下次启动按最新 assets 重导。
        await customStatement('DELETE FROM pack_imports');
        await customStatement('DELETE FROM questions');
        await customStatement('DELETE FROM question_progresses');
      }
    },
  );

  static QueryExecutor _open() {
    // Web 端库名带版本后缀：题库大清洗后避免沿用旧 IndexedDB。
    if (kIsWeb) {
      return driftDatabase(
        name: 'knowstack_bank_v4',
        web: DriftWebOptions(
          sqlite3Wasm: Uri.parse('sqlite3.wasm'),
          driftWorker: Uri.parse('drift_worker.js'),
        ),
      );
    }
    return driftDatabase(name: 'knowstack');
  }
}
