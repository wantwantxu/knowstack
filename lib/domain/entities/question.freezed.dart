// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionOption {

 String get key; String get text;
/// Create a copy of QuestionOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionOptionCopyWith<QuestionOption> get copyWith => _$QuestionOptionCopyWithImpl<QuestionOption>(this as QuestionOption, _$identity);

  /// Serializes this QuestionOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuestionOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionOption&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuestionOption;
  return Object.hash(runtimeType,_this.key,_this.text);
}

@override
String toString() {
  final _this = this as QuestionOption;
  return 'QuestionOption(key: ${_this.key}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $QuestionOptionCopyWith<$Res>  {
  factory $QuestionOptionCopyWith(QuestionOption value, $Res Function(QuestionOption) _then) = _$QuestionOptionCopyWithImpl;
@useResult
$Res call({
 String key, String text
});




}
/// @nodoc
class _$QuestionOptionCopyWithImpl<$Res>
    implements $QuestionOptionCopyWith<$Res> {
  _$QuestionOptionCopyWithImpl(this._self, this._then);

  final QuestionOption _self;
  final $Res Function(QuestionOption) _then;

/// Create a copy of QuestionOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? text = null,}) {
  return _then(QuestionOption(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionOption].
extension QuestionOptionPatterns on QuestionOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionOption value)  $default,){
final _that = this;
switch (_that) {
case _QuestionOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionOption value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionOption() when $default != null:
return $default(_that.key,_that.text);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String text)  $default,) {final _that = this;
switch (_that) {
case _QuestionOption():
return $default(_that.key,_that.text);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String text)?  $default,) {final _that = this;
switch (_that) {
case _QuestionOption() when $default != null:
return $default(_that.key,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionOption implements QuestionOption {
  const _QuestionOption({required this.key, required this.text});
  factory _QuestionOption.fromJson(Map<String, dynamic> json) => _$QuestionOptionFromJson(json);

@override final  String key;
@override final  String text;

/// Create a copy of QuestionOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionOptionCopyWith<_QuestionOption> get copyWith => __$QuestionOptionCopyWithImpl<_QuestionOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionOption&&(identical(other.key, key) || other.key == key)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,text);
}

@override
String toString() {
    return 'QuestionOption(key: $key, text: $text)';
}


}

/// @nodoc
abstract mixin class _$QuestionOptionCopyWith<$Res> implements $QuestionOptionCopyWith<$Res> {
  factory _$QuestionOptionCopyWith(_QuestionOption value, $Res Function(_QuestionOption) _then) = __$QuestionOptionCopyWithImpl;
@override @useResult
$Res call({
 String key, String text
});




}
/// @nodoc
class __$QuestionOptionCopyWithImpl<$Res>
    implements _$QuestionOptionCopyWith<$Res> {
  __$QuestionOptionCopyWithImpl(this._self, this._then);

  final _QuestionOption _self;
  final $Res Function(_QuestionOption) _then;

/// Create a copy of QuestionOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? text = null,}) {
  return _then(_QuestionOption(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$QuestionAnswer {

 String? get text; List<String> get keys;
/// Create a copy of QuestionAnswer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionAnswerCopyWith<QuestionAnswer> get copyWith => _$QuestionAnswerCopyWithImpl<QuestionAnswer>(this as QuestionAnswer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuestionAnswer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionAnswer&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.keys, _this.keys));
}


@override
int get hashCode {
  final _this = this as QuestionAnswer;
  return Object.hash(runtimeType,_this.text,const DeepCollectionEquality().hash(_this.keys));
}

@override
String toString() {
  final _this = this as QuestionAnswer;
  return 'QuestionAnswer(text: ${_this.text}, keys: ${_this.keys})';
}


}

/// @nodoc
abstract mixin class $QuestionAnswerCopyWith<$Res>  {
  factory $QuestionAnswerCopyWith(QuestionAnswer value, $Res Function(QuestionAnswer) _then) = _$QuestionAnswerCopyWithImpl;
@useResult
$Res call({
 String? text, List<String> keys
});




}
/// @nodoc
class _$QuestionAnswerCopyWithImpl<$Res>
    implements $QuestionAnswerCopyWith<$Res> {
  _$QuestionAnswerCopyWithImpl(this._self, this._then);

  final QuestionAnswer _self;
  final $Res Function(QuestionAnswer) _then;

/// Create a copy of QuestionAnswer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = freezed,Object? keys = null,}) {
  return _then(QuestionAnswer(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,keys: null == keys ? _self.keys : keys // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionAnswer].
extension QuestionAnswerPatterns on QuestionAnswer {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionAnswer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionAnswer() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionAnswer value)  $default,){
final _that = this;
switch (_that) {
case _QuestionAnswer():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionAnswer value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionAnswer() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? text,  List<String> keys)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionAnswer() when $default != null:
return $default(_that.text,_that.keys);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? text,  List<String> keys)  $default,) {final _that = this;
switch (_that) {
case _QuestionAnswer():
return $default(_that.text,_that.keys);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? text,  List<String> keys)?  $default,) {final _that = this;
switch (_that) {
case _QuestionAnswer() when $default != null:
return $default(_that.text,_that.keys);case _:
  return null;

}
}

}

/// @nodoc


class _QuestionAnswer extends QuestionAnswer {
  const _QuestionAnswer({this.text,  List<String> keys = const <String>[]}): _keys = keys,super._();
  

@override final  String? text;
 final  List<String> _keys;
@override@JsonKey() List<String> get keys {
  if (_keys is EqualUnmodifiableListView) return _keys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keys);
}


/// Create a copy of QuestionAnswer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionAnswerCopyWith<_QuestionAnswer> get copyWith => __$QuestionAnswerCopyWithImpl<_QuestionAnswer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionAnswer&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.keys, _keys));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,const DeepCollectionEquality().hash(_keys));
}

@override
String toString() {
    return 'QuestionAnswer(text: $text, keys: $keys)';
}


}

/// @nodoc
abstract mixin class _$QuestionAnswerCopyWith<$Res> implements $QuestionAnswerCopyWith<$Res> {
  factory _$QuestionAnswerCopyWith(_QuestionAnswer value, $Res Function(_QuestionAnswer) _then) = __$QuestionAnswerCopyWithImpl;
@override @useResult
$Res call({
 String? text, List<String> keys
});




}
/// @nodoc
class __$QuestionAnswerCopyWithImpl<$Res>
    implements _$QuestionAnswerCopyWith<$Res> {
  __$QuestionAnswerCopyWithImpl(this._self, this._then);

  final _QuestionAnswer _self;
  final $Res Function(_QuestionAnswer) _then;

/// Create a copy of QuestionAnswer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = freezed,Object? keys = null,}) {
  return _then(_QuestionAnswer(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,keys: null == keys ? _self._keys : keys // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$Question {

 String get id; String get title; String get categoryId; String? get subCategoryId; String? get knowledgePoint; QuestionType get questionType;@JsonKey(defaultValue: 3) int get difficulty;@JsonKey(defaultValue: 3) int get frequency;@JsonKey(defaultValue: <String>[]) List<String> get tags; String get question;@JsonKey(defaultValue: <QuestionOption>[]) List<QuestionOption> get options;@QuestionAnswerConverter() QuestionAnswer get answer; String? get analysis;@JsonKey(defaultValue: <String>[]) List<String> get keyPoints; String? get mnemonic; String? get interviewAnswer; String? get code; String? get scenarioBackground; String? get recommendedSolution; String? get theoryReference;@JsonKey(defaultValue: <String>[]) List<String> get relatedQuestions; String get sourceName; String? get sourceUrl; SourceType get sourceType; String? get applicableVersion; String? get sourceDate; String? get verifiedAt; ReviewStatus get reviewStatus; String? get projectType; String? get projectScale; String? get projectStage; String? get constraints; String? get projectRoles; String? get expectedActions; String? get managementDomain; String? get riskAnalysis; String? get practicalTips;@JsonKey(defaultValue: '') String get packId;
/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionCopyWith<Question> get copyWith => _$QuestionCopyWithImpl<Question>(this as Question, _$identity);

  /// Serializes this Question to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Question;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Question&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.subCategoryId, _this.subCategoryId) || other.subCategoryId == _this.subCategoryId)&&(identical(other.knowledgePoint, _this.knowledgePoint) || other.knowledgePoint == _this.knowledgePoint)&&(identical(other.questionType, _this.questionType) || other.questionType == _this.questionType)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.question, _this.question) || other.question == _this.question)&&const DeepCollectionEquality().equals(other.options, _this.options)&&(identical(other.answer, _this.answer) || other.answer == _this.answer)&&(identical(other.analysis, _this.analysis) || other.analysis == _this.analysis)&&const DeepCollectionEquality().equals(other.keyPoints, _this.keyPoints)&&(identical(other.mnemonic, _this.mnemonic) || other.mnemonic == _this.mnemonic)&&(identical(other.interviewAnswer, _this.interviewAnswer) || other.interviewAnswer == _this.interviewAnswer)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.scenarioBackground, _this.scenarioBackground) || other.scenarioBackground == _this.scenarioBackground)&&(identical(other.recommendedSolution, _this.recommendedSolution) || other.recommendedSolution == _this.recommendedSolution)&&(identical(other.theoryReference, _this.theoryReference) || other.theoryReference == _this.theoryReference)&&const DeepCollectionEquality().equals(other.relatedQuestions, _this.relatedQuestions)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.applicableVersion, _this.applicableVersion) || other.applicableVersion == _this.applicableVersion)&&(identical(other.sourceDate, _this.sourceDate) || other.sourceDate == _this.sourceDate)&&(identical(other.verifiedAt, _this.verifiedAt) || other.verifiedAt == _this.verifiedAt)&&(identical(other.reviewStatus, _this.reviewStatus) || other.reviewStatus == _this.reviewStatus)&&(identical(other.projectType, _this.projectType) || other.projectType == _this.projectType)&&(identical(other.projectScale, _this.projectScale) || other.projectScale == _this.projectScale)&&(identical(other.projectStage, _this.projectStage) || other.projectStage == _this.projectStage)&&(identical(other.constraints, _this.constraints) || other.constraints == _this.constraints)&&(identical(other.projectRoles, _this.projectRoles) || other.projectRoles == _this.projectRoles)&&(identical(other.expectedActions, _this.expectedActions) || other.expectedActions == _this.expectedActions)&&(identical(other.managementDomain, _this.managementDomain) || other.managementDomain == _this.managementDomain)&&(identical(other.riskAnalysis, _this.riskAnalysis) || other.riskAnalysis == _this.riskAnalysis)&&(identical(other.practicalTips, _this.practicalTips) || other.practicalTips == _this.practicalTips)&&(identical(other.packId, _this.packId) || other.packId == _this.packId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Question;
  return Object.hashAll([runtimeType,_this.id,_this.title,_this.categoryId,_this.subCategoryId,_this.knowledgePoint,_this.questionType,_this.difficulty,_this.frequency,const DeepCollectionEquality().hash(_this.tags),_this.question,const DeepCollectionEquality().hash(_this.options),_this.answer,_this.analysis,const DeepCollectionEquality().hash(_this.keyPoints),_this.mnemonic,_this.interviewAnswer,_this.code,_this.scenarioBackground,_this.recommendedSolution,_this.theoryReference,const DeepCollectionEquality().hash(_this.relatedQuestions),_this.sourceName,_this.sourceUrl,_this.sourceType,_this.applicableVersion,_this.sourceDate,_this.verifiedAt,_this.reviewStatus,_this.projectType,_this.projectScale,_this.projectStage,_this.constraints,_this.projectRoles,_this.expectedActions,_this.managementDomain,_this.riskAnalysis,_this.practicalTips,_this.packId]);
}

@override
String toString() {
  final _this = this as Question;
  return 'Question(id: ${_this.id}, title: ${_this.title}, categoryId: ${_this.categoryId}, subCategoryId: ${_this.subCategoryId}, knowledgePoint: ${_this.knowledgePoint}, questionType: ${_this.questionType}, difficulty: ${_this.difficulty}, frequency: ${_this.frequency}, tags: ${_this.tags}, question: ${_this.question}, options: ${_this.options}, answer: ${_this.answer}, analysis: ${_this.analysis}, keyPoints: ${_this.keyPoints}, mnemonic: ${_this.mnemonic}, interviewAnswer: ${_this.interviewAnswer}, code: ${_this.code}, scenarioBackground: ${_this.scenarioBackground}, recommendedSolution: ${_this.recommendedSolution}, theoryReference: ${_this.theoryReference}, relatedQuestions: ${_this.relatedQuestions}, sourceName: ${_this.sourceName}, sourceUrl: ${_this.sourceUrl}, sourceType: ${_this.sourceType}, applicableVersion: ${_this.applicableVersion}, sourceDate: ${_this.sourceDate}, verifiedAt: ${_this.verifiedAt}, reviewStatus: ${_this.reviewStatus}, projectType: ${_this.projectType}, projectScale: ${_this.projectScale}, projectStage: ${_this.projectStage}, constraints: ${_this.constraints}, projectRoles: ${_this.projectRoles}, expectedActions: ${_this.expectedActions}, managementDomain: ${_this.managementDomain}, riskAnalysis: ${_this.riskAnalysis}, practicalTips: ${_this.practicalTips}, packId: ${_this.packId})';
}


}

/// @nodoc
abstract mixin class $QuestionCopyWith<$Res>  {
  factory $QuestionCopyWith(Question value, $Res Function(Question) _then) = _$QuestionCopyWithImpl;
@useResult
$Res call({
 String id, String title, String categoryId, String? subCategoryId, String? knowledgePoint, QuestionType questionType,@JsonKey(defaultValue: 3) int difficulty,@JsonKey(defaultValue: 3) int frequency,@JsonKey(defaultValue: <String>[]) List<String> tags, String question,@JsonKey(defaultValue: <QuestionOption>[]) List<QuestionOption> options,@QuestionAnswerConverter() QuestionAnswer answer, String? analysis,@JsonKey(defaultValue: <String>[]) List<String> keyPoints, String? mnemonic, String? interviewAnswer, String? code, String? scenarioBackground, String? recommendedSolution, String? theoryReference,@JsonKey(defaultValue: <String>[]) List<String> relatedQuestions, String sourceName, String? sourceUrl, SourceType sourceType, String? applicableVersion, String? sourceDate, String? verifiedAt, ReviewStatus reviewStatus, String? projectType, String? projectScale, String? projectStage, String? constraints, String? projectRoles, String? expectedActions, String? managementDomain, String? riskAnalysis, String? practicalTips,@JsonKey(defaultValue: '') String packId
});


$QuestionAnswerCopyWith<$Res> get answer;

}
/// @nodoc
class _$QuestionCopyWithImpl<$Res>
    implements $QuestionCopyWith<$Res> {
  _$QuestionCopyWithImpl(this._self, this._then);

  final Question _self;
  final $Res Function(Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? categoryId = null,Object? subCategoryId = freezed,Object? knowledgePoint = freezed,Object? questionType = null,Object? difficulty = null,Object? frequency = null,Object? tags = null,Object? question = null,Object? options = null,Object? answer = null,Object? analysis = freezed,Object? keyPoints = null,Object? mnemonic = freezed,Object? interviewAnswer = freezed,Object? code = freezed,Object? scenarioBackground = freezed,Object? recommendedSolution = freezed,Object? theoryReference = freezed,Object? relatedQuestions = null,Object? sourceName = null,Object? sourceUrl = freezed,Object? sourceType = null,Object? applicableVersion = freezed,Object? sourceDate = freezed,Object? verifiedAt = freezed,Object? reviewStatus = null,Object? projectType = freezed,Object? projectScale = freezed,Object? projectStage = freezed,Object? constraints = freezed,Object? projectRoles = freezed,Object? expectedActions = freezed,Object? managementDomain = freezed,Object? riskAnalysis = freezed,Object? practicalTips = freezed,Object? packId = null,}) {
  return _then(Question(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,subCategoryId: freezed == subCategoryId ? _self.subCategoryId : subCategoryId // ignore: cast_nullable_to_non_nullable
as String?,knowledgePoint: freezed == knowledgePoint ? _self.knowledgePoint : knowledgePoint // ignore: cast_nullable_to_non_nullable
as String?,questionType: null == questionType ? _self.questionType : questionType // ignore: cast_nullable_to_non_nullable
as QuestionType,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<QuestionOption>,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as QuestionAnswer,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as String?,keyPoints: null == keyPoints ? _self.keyPoints : keyPoints // ignore: cast_nullable_to_non_nullable
as List<String>,mnemonic: freezed == mnemonic ? _self.mnemonic : mnemonic // ignore: cast_nullable_to_non_nullable
as String?,interviewAnswer: freezed == interviewAnswer ? _self.interviewAnswer : interviewAnswer // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,scenarioBackground: freezed == scenarioBackground ? _self.scenarioBackground : scenarioBackground // ignore: cast_nullable_to_non_nullable
as String?,recommendedSolution: freezed == recommendedSolution ? _self.recommendedSolution : recommendedSolution // ignore: cast_nullable_to_non_nullable
as String?,theoryReference: freezed == theoryReference ? _self.theoryReference : theoryReference // ignore: cast_nullable_to_non_nullable
as String?,relatedQuestions: null == relatedQuestions ? _self.relatedQuestions : relatedQuestions // ignore: cast_nullable_to_non_nullable
as List<String>,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as SourceType,applicableVersion: freezed == applicableVersion ? _self.applicableVersion : applicableVersion // ignore: cast_nullable_to_non_nullable
as String?,sourceDate: freezed == sourceDate ? _self.sourceDate : sourceDate // ignore: cast_nullable_to_non_nullable
as String?,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as String?,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,projectType: freezed == projectType ? _self.projectType : projectType // ignore: cast_nullable_to_non_nullable
as String?,projectScale: freezed == projectScale ? _self.projectScale : projectScale // ignore: cast_nullable_to_non_nullable
as String?,projectStage: freezed == projectStage ? _self.projectStage : projectStage // ignore: cast_nullable_to_non_nullable
as String?,constraints: freezed == constraints ? _self.constraints : constraints // ignore: cast_nullable_to_non_nullable
as String?,projectRoles: freezed == projectRoles ? _self.projectRoles : projectRoles // ignore: cast_nullable_to_non_nullable
as String?,expectedActions: freezed == expectedActions ? _self.expectedActions : expectedActions // ignore: cast_nullable_to_non_nullable
as String?,managementDomain: freezed == managementDomain ? _self.managementDomain : managementDomain // ignore: cast_nullable_to_non_nullable
as String?,riskAnalysis: freezed == riskAnalysis ? _self.riskAnalysis : riskAnalysis // ignore: cast_nullable_to_non_nullable
as String?,practicalTips: freezed == practicalTips ? _self.practicalTips : practicalTips // ignore: cast_nullable_to_non_nullable
as String?,packId: null == packId ? _self.packId : packId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionAnswerCopyWith<$Res> get answer {
  
  return $QuestionAnswerCopyWith<$Res>(_self.answer, (value) {
    return _then(_self.copyWith(answer: value));
  });
}
}


/// Adds pattern-matching-related methods to [Question].
extension QuestionPatterns on Question {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Question value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Question value)  $default,){
final _that = this;
switch (_that) {
case _Question():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Question value)?  $default,){
final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String categoryId,  String? subCategoryId,  String? knowledgePoint,  QuestionType questionType, @JsonKey(defaultValue: 3)  int difficulty, @JsonKey(defaultValue: 3)  int frequency, @JsonKey(defaultValue: <String>[])  List<String> tags,  String question, @JsonKey(defaultValue: <QuestionOption>[])  List<QuestionOption> options, @QuestionAnswerConverter()  QuestionAnswer answer,  String? analysis, @JsonKey(defaultValue: <String>[])  List<String> keyPoints,  String? mnemonic,  String? interviewAnswer,  String? code,  String? scenarioBackground,  String? recommendedSolution,  String? theoryReference, @JsonKey(defaultValue: <String>[])  List<String> relatedQuestions,  String sourceName,  String? sourceUrl,  SourceType sourceType,  String? applicableVersion,  String? sourceDate,  String? verifiedAt,  ReviewStatus reviewStatus,  String? projectType,  String? projectScale,  String? projectStage,  String? constraints,  String? projectRoles,  String? expectedActions,  String? managementDomain,  String? riskAnalysis,  String? practicalTips, @JsonKey(defaultValue: '')  String packId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that.id,_that.title,_that.categoryId,_that.subCategoryId,_that.knowledgePoint,_that.questionType,_that.difficulty,_that.frequency,_that.tags,_that.question,_that.options,_that.answer,_that.analysis,_that.keyPoints,_that.mnemonic,_that.interviewAnswer,_that.code,_that.scenarioBackground,_that.recommendedSolution,_that.theoryReference,_that.relatedQuestions,_that.sourceName,_that.sourceUrl,_that.sourceType,_that.applicableVersion,_that.sourceDate,_that.verifiedAt,_that.reviewStatus,_that.projectType,_that.projectScale,_that.projectStage,_that.constraints,_that.projectRoles,_that.expectedActions,_that.managementDomain,_that.riskAnalysis,_that.practicalTips,_that.packId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String categoryId,  String? subCategoryId,  String? knowledgePoint,  QuestionType questionType, @JsonKey(defaultValue: 3)  int difficulty, @JsonKey(defaultValue: 3)  int frequency, @JsonKey(defaultValue: <String>[])  List<String> tags,  String question, @JsonKey(defaultValue: <QuestionOption>[])  List<QuestionOption> options, @QuestionAnswerConverter()  QuestionAnswer answer,  String? analysis, @JsonKey(defaultValue: <String>[])  List<String> keyPoints,  String? mnemonic,  String? interviewAnswer,  String? code,  String? scenarioBackground,  String? recommendedSolution,  String? theoryReference, @JsonKey(defaultValue: <String>[])  List<String> relatedQuestions,  String sourceName,  String? sourceUrl,  SourceType sourceType,  String? applicableVersion,  String? sourceDate,  String? verifiedAt,  ReviewStatus reviewStatus,  String? projectType,  String? projectScale,  String? projectStage,  String? constraints,  String? projectRoles,  String? expectedActions,  String? managementDomain,  String? riskAnalysis,  String? practicalTips, @JsonKey(defaultValue: '')  String packId)  $default,) {final _that = this;
switch (_that) {
case _Question():
return $default(_that.id,_that.title,_that.categoryId,_that.subCategoryId,_that.knowledgePoint,_that.questionType,_that.difficulty,_that.frequency,_that.tags,_that.question,_that.options,_that.answer,_that.analysis,_that.keyPoints,_that.mnemonic,_that.interviewAnswer,_that.code,_that.scenarioBackground,_that.recommendedSolution,_that.theoryReference,_that.relatedQuestions,_that.sourceName,_that.sourceUrl,_that.sourceType,_that.applicableVersion,_that.sourceDate,_that.verifiedAt,_that.reviewStatus,_that.projectType,_that.projectScale,_that.projectStage,_that.constraints,_that.projectRoles,_that.expectedActions,_that.managementDomain,_that.riskAnalysis,_that.practicalTips,_that.packId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String categoryId,  String? subCategoryId,  String? knowledgePoint,  QuestionType questionType, @JsonKey(defaultValue: 3)  int difficulty, @JsonKey(defaultValue: 3)  int frequency, @JsonKey(defaultValue: <String>[])  List<String> tags,  String question, @JsonKey(defaultValue: <QuestionOption>[])  List<QuestionOption> options, @QuestionAnswerConverter()  QuestionAnswer answer,  String? analysis, @JsonKey(defaultValue: <String>[])  List<String> keyPoints,  String? mnemonic,  String? interviewAnswer,  String? code,  String? scenarioBackground,  String? recommendedSolution,  String? theoryReference, @JsonKey(defaultValue: <String>[])  List<String> relatedQuestions,  String sourceName,  String? sourceUrl,  SourceType sourceType,  String? applicableVersion,  String? sourceDate,  String? verifiedAt,  ReviewStatus reviewStatus,  String? projectType,  String? projectScale,  String? projectStage,  String? constraints,  String? projectRoles,  String? expectedActions,  String? managementDomain,  String? riskAnalysis,  String? practicalTips, @JsonKey(defaultValue: '')  String packId)?  $default,) {final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that.id,_that.title,_that.categoryId,_that.subCategoryId,_that.knowledgePoint,_that.questionType,_that.difficulty,_that.frequency,_that.tags,_that.question,_that.options,_that.answer,_that.analysis,_that.keyPoints,_that.mnemonic,_that.interviewAnswer,_that.code,_that.scenarioBackground,_that.recommendedSolution,_that.theoryReference,_that.relatedQuestions,_that.sourceName,_that.sourceUrl,_that.sourceType,_that.applicableVersion,_that.sourceDate,_that.verifiedAt,_that.reviewStatus,_that.projectType,_that.projectScale,_that.projectStage,_that.constraints,_that.projectRoles,_that.expectedActions,_that.managementDomain,_that.riskAnalysis,_that.practicalTips,_that.packId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Question extends Question {
  const _Question({required this.id, required this.title, required this.categoryId, this.subCategoryId, this.knowledgePoint, required this.questionType, @JsonKey(defaultValue: 3) required this.difficulty, @JsonKey(defaultValue: 3) required this.frequency, @JsonKey(defaultValue: <String>[]) required  List<String> tags, required this.question, @JsonKey(defaultValue: <QuestionOption>[]) required  List<QuestionOption> options, @QuestionAnswerConverter() required this.answer, this.analysis, @JsonKey(defaultValue: <String>[]) required  List<String> keyPoints, this.mnemonic, this.interviewAnswer, this.code, this.scenarioBackground, this.recommendedSolution, this.theoryReference, @JsonKey(defaultValue: <String>[]) required  List<String> relatedQuestions, required this.sourceName, this.sourceUrl, required this.sourceType, this.applicableVersion, this.sourceDate, this.verifiedAt, required this.reviewStatus, this.projectType, this.projectScale, this.projectStage, this.constraints, this.projectRoles, this.expectedActions, this.managementDomain, this.riskAnalysis, this.practicalTips, @JsonKey(defaultValue: '') required this.packId}): _tags = tags,_options = options,_keyPoints = keyPoints,_relatedQuestions = relatedQuestions,super._();
  factory _Question.fromJson(Map<String, dynamic> json) => _$QuestionFromJson(json);

@override final  String id;
@override final  String title;
@override final  String categoryId;
@override final  String? subCategoryId;
@override final  String? knowledgePoint;
@override final  QuestionType questionType;
@override@JsonKey(defaultValue: 3) final  int difficulty;
@override@JsonKey(defaultValue: 3) final  int frequency;
 final  List<String> _tags;
@override@JsonKey(defaultValue: <String>[]) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String question;
 final  List<QuestionOption> _options;
@override@JsonKey(defaultValue: <QuestionOption>[]) List<QuestionOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override@QuestionAnswerConverter() final  QuestionAnswer answer;
@override final  String? analysis;
 final  List<String> _keyPoints;
@override@JsonKey(defaultValue: <String>[]) List<String> get keyPoints {
  if (_keyPoints is EqualUnmodifiableListView) return _keyPoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keyPoints);
}

@override final  String? mnemonic;
@override final  String? interviewAnswer;
@override final  String? code;
@override final  String? scenarioBackground;
@override final  String? recommendedSolution;
@override final  String? theoryReference;
 final  List<String> _relatedQuestions;
@override@JsonKey(defaultValue: <String>[]) List<String> get relatedQuestions {
  if (_relatedQuestions is EqualUnmodifiableListView) return _relatedQuestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_relatedQuestions);
}

@override final  String sourceName;
@override final  String? sourceUrl;
@override final  SourceType sourceType;
@override final  String? applicableVersion;
@override final  String? sourceDate;
@override final  String? verifiedAt;
@override final  ReviewStatus reviewStatus;
@override final  String? projectType;
@override final  String? projectScale;
@override final  String? projectStage;
@override final  String? constraints;
@override final  String? projectRoles;
@override final  String? expectedActions;
@override final  String? managementDomain;
@override final  String? riskAnalysis;
@override final  String? practicalTips;
@override@JsonKey(defaultValue: '') final  String packId;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionCopyWith<_Question> get copyWith => __$QuestionCopyWithImpl<_Question>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Question&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.subCategoryId, subCategoryId) || other.subCategoryId == subCategoryId)&&(identical(other.knowledgePoint, knowledgePoint) || other.knowledgePoint == knowledgePoint)&&(identical(other.questionType, questionType) || other.questionType == questionType)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.question, question) || other.question == question)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.analysis, analysis) || other.analysis == analysis)&&const DeepCollectionEquality().equals(other.keyPoints, _keyPoints)&&(identical(other.mnemonic, mnemonic) || other.mnemonic == mnemonic)&&(identical(other.interviewAnswer, interviewAnswer) || other.interviewAnswer == interviewAnswer)&&(identical(other.code, code) || other.code == code)&&(identical(other.scenarioBackground, scenarioBackground) || other.scenarioBackground == scenarioBackground)&&(identical(other.recommendedSolution, recommendedSolution) || other.recommendedSolution == recommendedSolution)&&(identical(other.theoryReference, theoryReference) || other.theoryReference == theoryReference)&&const DeepCollectionEquality().equals(other.relatedQuestions, _relatedQuestions)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.applicableVersion, applicableVersion) || other.applicableVersion == applicableVersion)&&(identical(other.sourceDate, sourceDate) || other.sourceDate == sourceDate)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.reviewStatus, reviewStatus) || other.reviewStatus == reviewStatus)&&(identical(other.projectType, projectType) || other.projectType == projectType)&&(identical(other.projectScale, projectScale) || other.projectScale == projectScale)&&(identical(other.projectStage, projectStage) || other.projectStage == projectStage)&&(identical(other.constraints, constraints) || other.constraints == constraints)&&(identical(other.projectRoles, projectRoles) || other.projectRoles == projectRoles)&&(identical(other.expectedActions, expectedActions) || other.expectedActions == expectedActions)&&(identical(other.managementDomain, managementDomain) || other.managementDomain == managementDomain)&&(identical(other.riskAnalysis, riskAnalysis) || other.riskAnalysis == riskAnalysis)&&(identical(other.practicalTips, practicalTips) || other.practicalTips == practicalTips)&&(identical(other.packId, packId) || other.packId == packId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,title,categoryId,subCategoryId,knowledgePoint,questionType,difficulty,frequency,const DeepCollectionEquality().hash(_tags),question,const DeepCollectionEquality().hash(_options),answer,analysis,const DeepCollectionEquality().hash(_keyPoints),mnemonic,interviewAnswer,code,scenarioBackground,recommendedSolution,theoryReference,const DeepCollectionEquality().hash(_relatedQuestions),sourceName,sourceUrl,sourceType,applicableVersion,sourceDate,verifiedAt,reviewStatus,projectType,projectScale,projectStage,constraints,projectRoles,expectedActions,managementDomain,riskAnalysis,practicalTips,packId]);
}

@override
String toString() {
    return 'Question(id: $id, title: $title, categoryId: $categoryId, subCategoryId: $subCategoryId, knowledgePoint: $knowledgePoint, questionType: $questionType, difficulty: $difficulty, frequency: $frequency, tags: $tags, question: $question, options: $options, answer: $answer, analysis: $analysis, keyPoints: $keyPoints, mnemonic: $mnemonic, interviewAnswer: $interviewAnswer, code: $code, scenarioBackground: $scenarioBackground, recommendedSolution: $recommendedSolution, theoryReference: $theoryReference, relatedQuestions: $relatedQuestions, sourceName: $sourceName, sourceUrl: $sourceUrl, sourceType: $sourceType, applicableVersion: $applicableVersion, sourceDate: $sourceDate, verifiedAt: $verifiedAt, reviewStatus: $reviewStatus, projectType: $projectType, projectScale: $projectScale, projectStage: $projectStage, constraints: $constraints, projectRoles: $projectRoles, expectedActions: $expectedActions, managementDomain: $managementDomain, riskAnalysis: $riskAnalysis, practicalTips: $practicalTips, packId: $packId)';
}


}

/// @nodoc
abstract mixin class _$QuestionCopyWith<$Res> implements $QuestionCopyWith<$Res> {
  factory _$QuestionCopyWith(_Question value, $Res Function(_Question) _then) = __$QuestionCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String categoryId, String? subCategoryId, String? knowledgePoint, QuestionType questionType,@JsonKey(defaultValue: 3) int difficulty,@JsonKey(defaultValue: 3) int frequency,@JsonKey(defaultValue: <String>[]) List<String> tags, String question,@JsonKey(defaultValue: <QuestionOption>[]) List<QuestionOption> options,@QuestionAnswerConverter() QuestionAnswer answer, String? analysis,@JsonKey(defaultValue: <String>[]) List<String> keyPoints, String? mnemonic, String? interviewAnswer, String? code, String? scenarioBackground, String? recommendedSolution, String? theoryReference,@JsonKey(defaultValue: <String>[]) List<String> relatedQuestions, String sourceName, String? sourceUrl, SourceType sourceType, String? applicableVersion, String? sourceDate, String? verifiedAt, ReviewStatus reviewStatus, String? projectType, String? projectScale, String? projectStage, String? constraints, String? projectRoles, String? expectedActions, String? managementDomain, String? riskAnalysis, String? practicalTips,@JsonKey(defaultValue: '') String packId
});


@override $QuestionAnswerCopyWith<$Res> get answer;

}
/// @nodoc
class __$QuestionCopyWithImpl<$Res>
    implements _$QuestionCopyWith<$Res> {
  __$QuestionCopyWithImpl(this._self, this._then);

  final _Question _self;
  final $Res Function(_Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? categoryId = null,Object? subCategoryId = freezed,Object? knowledgePoint = freezed,Object? questionType = null,Object? difficulty = null,Object? frequency = null,Object? tags = null,Object? question = null,Object? options = null,Object? answer = null,Object? analysis = freezed,Object? keyPoints = null,Object? mnemonic = freezed,Object? interviewAnswer = freezed,Object? code = freezed,Object? scenarioBackground = freezed,Object? recommendedSolution = freezed,Object? theoryReference = freezed,Object? relatedQuestions = null,Object? sourceName = null,Object? sourceUrl = freezed,Object? sourceType = null,Object? applicableVersion = freezed,Object? sourceDate = freezed,Object? verifiedAt = freezed,Object? reviewStatus = null,Object? projectType = freezed,Object? projectScale = freezed,Object? projectStage = freezed,Object? constraints = freezed,Object? projectRoles = freezed,Object? expectedActions = freezed,Object? managementDomain = freezed,Object? riskAnalysis = freezed,Object? practicalTips = freezed,Object? packId = null,}) {
  return _then(_Question(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,subCategoryId: freezed == subCategoryId ? _self.subCategoryId : subCategoryId // ignore: cast_nullable_to_non_nullable
as String?,knowledgePoint: freezed == knowledgePoint ? _self.knowledgePoint : knowledgePoint // ignore: cast_nullable_to_non_nullable
as String?,questionType: null == questionType ? _self.questionType : questionType // ignore: cast_nullable_to_non_nullable
as QuestionType,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<QuestionOption>,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as QuestionAnswer,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as String?,keyPoints: null == keyPoints ? _self._keyPoints : keyPoints // ignore: cast_nullable_to_non_nullable
as List<String>,mnemonic: freezed == mnemonic ? _self.mnemonic : mnemonic // ignore: cast_nullable_to_non_nullable
as String?,interviewAnswer: freezed == interviewAnswer ? _self.interviewAnswer : interviewAnswer // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,scenarioBackground: freezed == scenarioBackground ? _self.scenarioBackground : scenarioBackground // ignore: cast_nullable_to_non_nullable
as String?,recommendedSolution: freezed == recommendedSolution ? _self.recommendedSolution : recommendedSolution // ignore: cast_nullable_to_non_nullable
as String?,theoryReference: freezed == theoryReference ? _self.theoryReference : theoryReference // ignore: cast_nullable_to_non_nullable
as String?,relatedQuestions: null == relatedQuestions ? _self._relatedQuestions : relatedQuestions // ignore: cast_nullable_to_non_nullable
as List<String>,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as SourceType,applicableVersion: freezed == applicableVersion ? _self.applicableVersion : applicableVersion // ignore: cast_nullable_to_non_nullable
as String?,sourceDate: freezed == sourceDate ? _self.sourceDate : sourceDate // ignore: cast_nullable_to_non_nullable
as String?,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as String?,reviewStatus: null == reviewStatus ? _self.reviewStatus : reviewStatus // ignore: cast_nullable_to_non_nullable
as ReviewStatus,projectType: freezed == projectType ? _self.projectType : projectType // ignore: cast_nullable_to_non_nullable
as String?,projectScale: freezed == projectScale ? _self.projectScale : projectScale // ignore: cast_nullable_to_non_nullable
as String?,projectStage: freezed == projectStage ? _self.projectStage : projectStage // ignore: cast_nullable_to_non_nullable
as String?,constraints: freezed == constraints ? _self.constraints : constraints // ignore: cast_nullable_to_non_nullable
as String?,projectRoles: freezed == projectRoles ? _self.projectRoles : projectRoles // ignore: cast_nullable_to_non_nullable
as String?,expectedActions: freezed == expectedActions ? _self.expectedActions : expectedActions // ignore: cast_nullable_to_non_nullable
as String?,managementDomain: freezed == managementDomain ? _self.managementDomain : managementDomain // ignore: cast_nullable_to_non_nullable
as String?,riskAnalysis: freezed == riskAnalysis ? _self.riskAnalysis : riskAnalysis // ignore: cast_nullable_to_non_nullable
as String?,practicalTips: freezed == practicalTips ? _self.practicalTips : practicalTips // ignore: cast_nullable_to_non_nullable
as String?,packId: null == packId ? _self.packId : packId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionAnswerCopyWith<$Res> get answer {
  
  return $QuestionAnswerCopyWith<$Res>(_self.answer, (value) {
    return _then(_self.copyWith(answer: value));
  });
}
}

// dart format on
