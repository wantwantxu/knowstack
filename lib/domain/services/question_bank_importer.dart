import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_bank_importer.freezed.dart';

@freezed
abstract class ImportResult with _$ImportResult {
  const factory ImportResult({
    @Default(<String>[]) List<String> importedPacks,
    @Default(<String>[]) List<String> skippedPacks,
    @Default(0) int importedQuestions,
    @Default(<String>[]) List<String> errors,
    @Default(<String>[]) List<String> warnings,
  }) = _ImportResult;

  const ImportResult._();

  bool get hasErrors => errors.isNotEmpty;
}

abstract interface class QuestionBankImporter {
  /// 导入随 App 打包的题库（assets/question_bank），按 manifest 的 version 做增量。
  /// [force] 为 true 时清空本地题包版本记录，强制整包重导（用于去重/纠错后立刻生效）。
  Future<ImportResult> importBundled({bool force = false});

  /// 导入用户选择的单个题包 JSON 文件内容。
  Future<ImportResult> importFromJson(String content, {String? sourceLabel});

  /// 从远程 manifest 拉取并增量更新题包。
  Future<ImportResult> updateFromRemote(String manifestUrl);
}
