import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/enums.dart';
import '../../domain/repositories/question_repository.dart';

part 'navigation_args.freezed.dart';

@freezed
abstract class QuestionListArgs with _$QuestionListArgs {
  const factory QuestionListArgs({
    required String title,
    required QuestionQuery query,
    String? subtitle,
  }) = _QuestionListArgs;
}

@freezed
abstract class PracticeRequest with _$PracticeRequest {
  const factory PracticeRequest({
    required StudyMode mode,
    required QuestionQuery query,
    required String title,
  }) = _PracticeRequest;
}
