import 'dart:convert';

import 'package:drift/drift.dart';

import '../../domain/services/data_backup.dart';
import '../database/app_database.dart';

/// 基于 drift 的通用备份：逐表读取原始行 -> JSON；恢复时先清空再整表插入。
class DriftBackupService {
  const DriftBackupService(this._db);

  final AppDatabase _db;

  Future<BackupData> exportData({
    Map<String, Object?> settings = const {},
  }) async {
    final tables = <String, List<Map<String, Object?>>>{};
    for (final tableName in backupTables) {
      final rows = await _db
          .customSelect('SELECT * FROM $tableName')
          .get();
      tables[tableName] = rows
          .map((row) => Map<String, Object?>.from(row.data))
          .toList(growable: false);
    }
    return BackupData(
      exportedAt: DateTime.now().toIso8601String(),
      tables: tables,
      settings: settings,
      questionCount: tables['questions']?.length ?? 0,
      progressCount: tables['question_progresses']?.length ?? 0,
      recordCount: tables['study_records']?.length ?? 0,
    );
  }

  /// 恢复数据。使用事务保证原子性：任一步失败则全部回滚。
  /// [mode] = 'replace' 完全替换（先删后插）或 'merge' 仅合并学习数据。
  Future<void> restore(BackupData data, {String mode = 'replace'}) async {
    await _db.transaction(() async {
      final tables = mode == 'replace' ? backupTables : _mergeTables;
      for (final tableName in tables) {
        final rows = data.tables[tableName];
        if (rows == null || rows.isEmpty) continue;

        if (mode == 'replace') {
          await _db.customStatement('DELETE FROM $tableName');
        }

        final columns = rows.first.keys.toList(growable: false);
        if (columns.isEmpty) continue;
        final columnList = columns.map((c) => '"$c"').join(', ');
        final placeholders = List.generate(
          columns.length,
          (index) => '?${index + 1}',
        ).join(', ');
        final statement =
            'INSERT OR REPLACE INTO $tableName ($columnList) VALUES ($placeholders)';

        for (final row in rows) {
          final variables = <Variable<Object>>[
            for (final column in columns)
              Variable<Object>(_normalize(row[column])),
          ];
          await _db.customStatement(statement, variables);
        }
      }
    });
  }

  Object? _normalize(Object? value) {
    if (value is bool) return value ? 1 : 0;
    if (value is Map || value is List) return jsonEncode(value);
    return value;
  }
}

/// 合并模式仅覆盖学习数据，不动题库/分类（避免题库版本回退）。
const List<String> _mergeTables = [
  'question_progresses',
  'study_records',
  'study_sessions',
  'saved_templates',
];
