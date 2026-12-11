import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:knowstack/domain/services/data_backup.dart';

void main() {
  test('解析合法备份文件', () {
    final json = jsonEncode({
      'format': kBackupFormat,
      'schemaVersion': kBackupSchemaVersion,
      'exportedAt': '2026-12-10T10:00:00.000',
      'tables': {
        'questions': [
          {'id': 'q1', 'title': '测试题'},
        ],
        'question_progresses': [
          {'questionId': 'q1', 'mastery': 'mastered'},
        ],
      },
      'settings': {'dailyGoal': 30},
    });
    final data = parseBackup(json);
    expect(data.questionCount, 1);
    expect(data.progressCount, 1);
    expect(data.settings['dailyGoal'], 30);
  });

  test('非法格式抛出异常', () {
    expect(
      () => parseBackup('{"format": "other"}'),
      throwsA(isA<BackupParseException>()),
    );
    expect(
      () => parseBackup('not json'),
      throwsA(isA<BackupParseException>()),
    );
  });

  test('导出再解析保持数据一致', () {
    final original = BackupData(
      exportedAt: '2026-12-10',
      tables: {
        'study_records': [
          {'id': 1, 'questionId': 'q1', 'isCorrect': 1},
        ],
      },
    );
    final parsed = parseBackup(original.toJson());
    expect(parsed.recordCount, 1);
    expect(parsed.tables['study_records']!.first['questionId'], 'q1');
  });
}
