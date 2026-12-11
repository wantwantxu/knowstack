import 'dart:io';

import 'package:knowstack/infrastructure/question_bank/pack_validator.dart';

const String _bankDir = 'assets/question_bank';

void main(List<String> args) {
  final categoriesFile = File('$_bankDir/categories.json');
  if (!categoriesFile.existsSync()) {
    stderr.writeln('找不到 $_bankDir/categories.json，请在项目根目录运行');
    exit(2);
  }
  final categoriesJson = decodeJsonObject(categoriesFile.readAsStringSync());
  if (categoriesJson == null) {
    stderr.writeln('categories.json 不是合法 JSON 对象');
    exit(2);
  }
  final categories = CategoryIndex.fromJson(categoriesJson);

  if (args.length == 1) {
    _validateSingle(File(args.first), categories);
    return;
  }

  final manifestFile = File('$_bankDir/manifest.json');
  if (!manifestFile.existsSync()) {
    stderr.writeln('找不到 $_bankDir/manifest.json');
    exit(2);
  }
  final manifest = decodeJsonObject(manifestFile.readAsStringSync());
  if (manifest == null) {
    stderr.writeln('manifest.json 不是合法 JSON 对象');
    exit(2);
  }

  final packsByFile = <String, Map<String, dynamic>>{};
  final rawPacks = manifest['packs'];
  if (rawPacks is List) {
    for (final entry in rawPacks.whereType<Map<String, dynamic>>()) {
      final file = entry['file'];
      if (file is! String) continue;
      final packFile = File('$_bankDir/$file');
      if (!packFile.existsSync()) continue;
      final pack = decodeJsonObject(packFile.readAsStringSync());
      if (pack != null) packsByFile[file] = pack;
    }
  }

  final result = validateManifest(manifest, packsByFile, categories);
  _report('assets/question_bank', result);
  exit(result.isValid ? 0 : 1);
}

void _validateSingle(File file, CategoryIndex categories) {
  if (!file.existsSync()) {
    stderr.writeln('文件不存在：${file.path}');
    exit(2);
  }
  final pack = decodeJsonObject(file.readAsStringSync());
  if (pack == null) {
    stderr.writeln('${file.path} 不是合法 JSON 对象');
    exit(2);
  }
  final result = PackValidator(categories: categories).validate(pack);
  _report(file.path, result);
  exit(result.isValid ? 0 : 1);
}

void _report(String target, PackValidationResult result) {
  for (final issue in result.issues) {
    final line = issue.toString();
    if (issue.isWarning) {
      stdout.writeln(line);
    } else {
      stderr.writeln(line);
    }
  }
  stdout.writeln(
    '$target: ${result.questionCount} 题，'
    '${result.errors.length} 个错误，${result.warnings.length} 个警告',
  );
}
