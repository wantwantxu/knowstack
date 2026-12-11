import 'dart:convert';
import 'dart:io';

import 'package:knowstack/infrastructure/question_bank/pack_validator.dart';

const String _bankDir = 'assets/question_bank';

/// 扫描 assets/question_bank/packs/*.json 生成 manifest.json。
/// 题包的 packId / name / module / version / updatedAt / 题目数量全部取自题包本身，
/// 避免 manifest 与题包不一致。
void main() {
  final packDir = Directory('$_bankDir/packs');
  if (!packDir.existsSync()) {
    stderr.writeln('找不到 $_bankDir/packs，请在项目根目录运行');
    exit(2);
  }

  final entries = <Map<String, Object?>>[];
  for (final entity in packDir.listSync().whereType<File>()) {
    if (!entity.path.endsWith('.json')) continue;
    final pack = decodeJsonObject(entity.readAsStringSync());
    if (pack == null) {
      stderr.writeln('跳过非法 JSON：${entity.path}');
      continue;
    }
    final packId = pack['packId'];
    final version = pack['version'];
    final questions = pack['questions'];
    if (packId is! String || version is! int || questions is! List) {
      stderr.writeln('跳过缺少 packId / version / questions 的题包：${entity.path}');
      continue;
    }
    final fileName = entity.uri.pathSegments.last;
    entries.add({
      'packId': packId,
      'name': pack['name'] ?? packId,
      'module': pack['module'],
      'file': 'packs/$fileName',
      'version': version,
      'questionCount': questions.length,
      'updatedAt': pack['updatedAt'],
    });
  }

  entries.sort(
    (a, b) => (a['packId']! as String).compareTo(b['packId']! as String),
  );

  final manifest = {
    'schemaVersion': kSchemaVersion,
    'generatedAt': DateTime.now().toIso8601String().substring(0, 10),
    'packs': entries,
  };

  const encoder = JsonEncoder.withIndent('  ');
  File('$_bankDir/manifest.json').writeAsStringSync(
    '${encoder.convert(manifest)}\n',
  );

  final total = entries.fold<int>(
    0,
    (sum, entry) => sum + (entry['questionCount']! as int),
  );
  stdout.writeln('已生成 manifest.json：${entries.length} 个题包，$total 题');
}
