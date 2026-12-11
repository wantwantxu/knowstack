// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionOption _$QuestionOptionFromJson(Map<String, dynamic> json) =>
    _QuestionOption(key: json['key'] as String, text: json['text'] as String);

Map<String, dynamic> _$QuestionOptionToJson(_QuestionOption instance) =>
    <String, dynamic>{'key': instance.key, 'text': instance.text};

_Question _$QuestionFromJson(Map<String, dynamic> json) => _Question(
  id: json['id'] as String,
  title: json['title'] as String,
  categoryId: json['categoryId'] as String,
  subCategoryId: json['subCategoryId'] as String?,
  knowledgePoint: json['knowledgePoint'] as String?,
  questionType: $enumDecode(_$QuestionTypeEnumMap, json['questionType']),
  difficulty: (json['difficulty'] as num?)?.toInt() ?? 3,
  frequency: (json['frequency'] as num?)?.toInt() ?? 3,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
  question: json['question'] as String,
  options:
      (json['options'] as List<dynamic>?)
          ?.map((e) => QuestionOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  answer: const QuestionAnswerConverter().fromJson(json['answer']),
  analysis: json['analysis'] as String?,
  keyPoints:
      (json['keyPoints'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
  mnemonic: json['mnemonic'] as String?,
  interviewAnswer: json['interviewAnswer'] as String?,
  code: json['code'] as String?,
  scenarioBackground: json['scenarioBackground'] as String?,
  recommendedSolution: json['recommendedSolution'] as String?,
  theoryReference: json['theoryReference'] as String?,
  relatedQuestions:
      (json['relatedQuestions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      [],
  sourceName: json['sourceName'] as String,
  sourceUrl: json['sourceUrl'] as String?,
  sourceType: $enumDecode(_$SourceTypeEnumMap, json['sourceType']),
  applicableVersion: json['applicableVersion'] as String?,
  sourceDate: json['sourceDate'] as String?,
  verifiedAt: json['verifiedAt'] as String?,
  reviewStatus: $enumDecode(_$ReviewStatusEnumMap, json['reviewStatus']),
  projectType: json['projectType'] as String?,
  projectScale: json['projectScale'] as String?,
  projectStage: json['projectStage'] as String?,
  constraints: json['constraints'] as String?,
  projectRoles: json['projectRoles'] as String?,
  expectedActions: json['expectedActions'] as String?,
  managementDomain: json['managementDomain'] as String?,
  riskAnalysis: json['riskAnalysis'] as String?,
  practicalTips: json['practicalTips'] as String?,
  packId: json['packId'] as String? ?? '',
);

Map<String, dynamic> _$QuestionToJson(_Question instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'categoryId': instance.categoryId,
  'subCategoryId': instance.subCategoryId,
  'knowledgePoint': instance.knowledgePoint,
  'questionType': _$QuestionTypeEnumMap[instance.questionType]!,
  'difficulty': instance.difficulty,
  'frequency': instance.frequency,
  'tags': instance.tags,
  'question': instance.question,
  'options': instance.options,
  'answer': const QuestionAnswerConverter().toJson(instance.answer),
  'analysis': instance.analysis,
  'keyPoints': instance.keyPoints,
  'mnemonic': instance.mnemonic,
  'interviewAnswer': instance.interviewAnswer,
  'code': instance.code,
  'scenarioBackground': instance.scenarioBackground,
  'recommendedSolution': instance.recommendedSolution,
  'theoryReference': instance.theoryReference,
  'relatedQuestions': instance.relatedQuestions,
  'sourceName': instance.sourceName,
  'sourceUrl': instance.sourceUrl,
  'sourceType': _$SourceTypeEnumMap[instance.sourceType]!,
  'applicableVersion': instance.applicableVersion,
  'sourceDate': instance.sourceDate,
  'verifiedAt': instance.verifiedAt,
  'reviewStatus': _$ReviewStatusEnumMap[instance.reviewStatus]!,
  'projectType': instance.projectType,
  'projectScale': instance.projectScale,
  'projectStage': instance.projectStage,
  'constraints': instance.constraints,
  'projectRoles': instance.projectRoles,
  'expectedActions': instance.expectedActions,
  'managementDomain': instance.managementDomain,
  'riskAnalysis': instance.riskAnalysis,
  'practicalTips': instance.practicalTips,
  'packId': instance.packId,
};

const _$QuestionTypeEnumMap = {
  QuestionType.recall: 'recall',
  QuestionType.single: 'single',
  QuestionType.multiple: 'multiple',
  QuestionType.judge: 'judge',
  QuestionType.scenario: 'scenario',
};

const _$SourceTypeEnumMap = {
  SourceType.publicRepo: 'publicRepo',
  SourceType.publicCommunity: 'publicCommunity',
  SourceType.officialDoc: 'officialDoc',
  SourceType.original: 'original',
  SourceType.aiGenerated: 'aiGenerated',
  SourceType.officialExam: 'officialExam',
};

const _$ReviewStatusEnumMap = {
  ReviewStatus.pending: 'pending',
  ReviewStatus.verified: 'verified',
  ReviewStatus.disputed: 'disputed',
};
