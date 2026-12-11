import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'question.freezed.dart';
part 'question.g.dart';

@freezed
abstract class QuestionOption with _$QuestionOption {
  const factory QuestionOption({
    required String key,
    required String text,
  }) = _QuestionOption;

  factory QuestionOption.fromJson(Map<String, Object?> json) =>
      _$QuestionOptionFromJson(json);
}

/// 题包 JSON 里 `answer` 既可能是 Markdown 文本，也可能是选项 key 数组。
@freezed
abstract class QuestionAnswer with _$QuestionAnswer {
  const factory QuestionAnswer({
    String? text,
    @Default(<String>[]) List<String> keys,
  }) = _QuestionAnswer;

  const QuestionAnswer._();

  bool get isEmpty => (text == null || text!.isEmpty) && keys.isEmpty;

  /// 选择题答案 key；判断题在无选项时为 `true` / `false`。
  List<String> get normalizedKeys =>
      keys.isNotEmpty ? keys : [if (text != null && text!.isNotEmpty) text!];
}

class QuestionAnswerConverter
    implements JsonConverter<QuestionAnswer, Object?> {
  const QuestionAnswerConverter();

  @override
  QuestionAnswer fromJson(Object? json) {
    if (json is String) {
      return QuestionAnswer(text: json);
    }
    if (json is List) {
      return QuestionAnswer(keys: json.map((e) => '$e').toList());
    }
    return const QuestionAnswer();
  }

  @override
  Object? toJson(QuestionAnswer object) =>
      object.keys.isNotEmpty ? object.keys : object.text;
}

@freezed
abstract class Question with _$Question {
  const factory Question({
    required String id,
    required String title,
    required String categoryId,
    String? subCategoryId,
    String? knowledgePoint,
    required QuestionType questionType,
    @JsonKey(defaultValue: 3) required int difficulty,
    @JsonKey(defaultValue: 3) required int frequency,
    @JsonKey(defaultValue: <String>[]) required List<String> tags,
    required String question,
    @JsonKey(defaultValue: <QuestionOption>[])
    required List<QuestionOption> options,
    @QuestionAnswerConverter() required QuestionAnswer answer,
    String? analysis,
    @JsonKey(defaultValue: <String>[]) required List<String> keyPoints,
    String? mnemonic,
    String? interviewAnswer,
    String? code,
    String? scenarioBackground,
    String? recommendedSolution,
    String? theoryReference,
    @JsonKey(defaultValue: <String>[]) required List<String> relatedQuestions,
    required String sourceName,
    String? sourceUrl,
    required SourceType sourceType,
    String? applicableVersion,
    String? sourceDate,
    String? verifiedAt,
    required ReviewStatus reviewStatus,
    String? projectType,
    String? projectScale,
    String? projectStage,
    String? constraints,
    String? projectRoles,
    String? expectedActions,
    String? managementDomain,
    String? riskAnalysis,
    String? practicalTips,
    @JsonKey(defaultValue: '') required String packId,
  }) = _Question;

  const Question._();

  factory Question.fromJson(Map<String, Object?> json) =>
      _$QuestionFromJson(json);

  bool get isAiGenerated => sourceType == SourceType.aiGenerated;

  bool get needsVerification => reviewStatus != ReviewStatus.verified;
}
