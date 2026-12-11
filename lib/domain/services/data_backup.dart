import 'dart:convert';

/// 数据备份文件格式：
/// {
///   "format": "knowstack-backup",
///   "schemaVersion": 3,
///   "exportedAt": "ISO8601",
///   "appVersion": "1.0.0",
///   "tables": { "<table>": [ {column: value}, ... ], ... },
///   "settings": { "dailyGoal": 20, "remoteManifestUrl": "" }
/// }

class BackupData {
  const BackupData({
    required this.exportedAt,
    required this.tables,
    this.settings = const {},
    this.questionCount = 0,
    this.progressCount = 0,
    this.recordCount = 0,
  });

  final String exportedAt;
  final Map<String, List<Map<String, Object?>>> tables;
  final Map<String, Object?> settings;
  final int questionCount;
  final int progressCount;
  final int recordCount;

  String toJson() => jsonEncode({
        'format': kBackupFormat,
        'schemaVersion': kBackupSchemaVersion,
        'exportedAt': exportedAt,
        'appVersion': '1.0.0',
        'tables': {
          for (final entry in tables.entries)
            entry.key: entry.value,
        },
        'settings': settings,
      });
}

class BackupParseException implements Exception {
  const BackupParseException(this.message);
  final String message;
  @override
  String toString() => message;
}

const String kBackupFormat = 'knowstack-backup';
const int kBackupSchemaVersion = 3;

/// 备份文件包含的表（顺序即为恢复顺序，保证外键依赖正确）。
const List<String> backupTables = [
  'categories',
  'questions',
  'question_progresses',
  'study_records',
  'study_sessions',
  'pack_imports',
  'saved_templates',
];

/// 解析并校验备份文件。
BackupData parseBackup(String content) {
  Object? decoded;
  try {
    decoded = jsonDecode(content);
  } on FormatException {
    throw const BackupParseException('文件不是合法的 JSON');
  }
  if (decoded is! Map<String, Object?>) {
    throw const BackupParseException('备份文件格式不正确（不是 JSON 对象）');
  }
  if (decoded['format'] != kBackupFormat) {
    throw const BackupParseException('这不是 KnowStack 备份文件');
  }
  final tablesRaw = decoded['tables'];
  if (tablesRaw is! Map<String, Object?>) {
    throw const BackupParseException('备份缺少 tables 数据');
  }
  final tables = <String, List<Map<String, Object?>>>{};
  for (final name in backupTables) {
    final value = tablesRaw[name];
    if (value == null) continue;
    if (value is! List) {
      throw BackupParseException('表 $name 的数据不是数组');
    }
    tables[name] = value
        .whereType<Map<String, Object?>>()
        .map((row) => Map<String, Object?>.from(row))
        .toList(growable: false);
  }
  if (tables.isEmpty) {
    throw const BackupParseException('备份文件中没有可恢复的数据表');
  }
  final settings = decoded['settings'];
  return BackupData(
    exportedAt: (decoded['exportedAt'] as String?) ?? '未知时间',
    settings: settings is Map<String, Object?>
        ? Map<String, Object?>.from(settings)
        : const {},
    tables: tables,
    questionCount: tables['questions']?.length ?? 0,
    progressCount: tables['question_progresses']?.length ?? 0,
    recordCount: tables['study_records']?.length ?? 0,
  );
}
