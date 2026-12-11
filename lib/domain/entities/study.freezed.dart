// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'study.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuestionProgress {

 String get questionId; MasteryLevel get mastery; double get easeFactor; int get intervalDays; int get repetitions; DateTime? get nextReviewAt; DateTime? get lastReviewedAt; int get correctCount; int get wrongCount; bool get isFavorite; bool get inWrongBook; DateTime? get lastStudiedAt;
/// Create a copy of QuestionProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionProgressCopyWith<QuestionProgress> get copyWith => _$QuestionProgressCopyWithImpl<QuestionProgress>(this as QuestionProgress, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuestionProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionProgress&&(identical(other.questionId, _this.questionId) || other.questionId == _this.questionId)&&(identical(other.mastery, _this.mastery) || other.mastery == _this.mastery)&&(identical(other.easeFactor, _this.easeFactor) || other.easeFactor == _this.easeFactor)&&(identical(other.intervalDays, _this.intervalDays) || other.intervalDays == _this.intervalDays)&&(identical(other.repetitions, _this.repetitions) || other.repetitions == _this.repetitions)&&(identical(other.nextReviewAt, _this.nextReviewAt) || other.nextReviewAt == _this.nextReviewAt)&&(identical(other.lastReviewedAt, _this.lastReviewedAt) || other.lastReviewedAt == _this.lastReviewedAt)&&(identical(other.correctCount, _this.correctCount) || other.correctCount == _this.correctCount)&&(identical(other.wrongCount, _this.wrongCount) || other.wrongCount == _this.wrongCount)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite)&&(identical(other.inWrongBook, _this.inWrongBook) || other.inWrongBook == _this.inWrongBook)&&(identical(other.lastStudiedAt, _this.lastStudiedAt) || other.lastStudiedAt == _this.lastStudiedAt));
}


@override
int get hashCode {
  final _this = this as QuestionProgress;
  return Object.hash(runtimeType,_this.questionId,_this.mastery,_this.easeFactor,_this.intervalDays,_this.repetitions,_this.nextReviewAt,_this.lastReviewedAt,_this.correctCount,_this.wrongCount,_this.isFavorite,_this.inWrongBook,_this.lastStudiedAt);
}

@override
String toString() {
  final _this = this as QuestionProgress;
  return 'QuestionProgress(questionId: ${_this.questionId}, mastery: ${_this.mastery}, easeFactor: ${_this.easeFactor}, intervalDays: ${_this.intervalDays}, repetitions: ${_this.repetitions}, nextReviewAt: ${_this.nextReviewAt}, lastReviewedAt: ${_this.lastReviewedAt}, correctCount: ${_this.correctCount}, wrongCount: ${_this.wrongCount}, isFavorite: ${_this.isFavorite}, inWrongBook: ${_this.inWrongBook}, lastStudiedAt: ${_this.lastStudiedAt})';
}


}

/// @nodoc
abstract mixin class $QuestionProgressCopyWith<$Res>  {
  factory $QuestionProgressCopyWith(QuestionProgress value, $Res Function(QuestionProgress) _then) = _$QuestionProgressCopyWithImpl;
@useResult
$Res call({
 String questionId, MasteryLevel mastery, double easeFactor, int intervalDays, int repetitions, DateTime? nextReviewAt, DateTime? lastReviewedAt, int correctCount, int wrongCount, bool isFavorite, bool inWrongBook, DateTime? lastStudiedAt
});




}
/// @nodoc
class _$QuestionProgressCopyWithImpl<$Res>
    implements $QuestionProgressCopyWith<$Res> {
  _$QuestionProgressCopyWithImpl(this._self, this._then);

  final QuestionProgress _self;
  final $Res Function(QuestionProgress) _then;

/// Create a copy of QuestionProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionId = null,Object? mastery = null,Object? easeFactor = null,Object? intervalDays = null,Object? repetitions = null,Object? nextReviewAt = freezed,Object? lastReviewedAt = freezed,Object? correctCount = null,Object? wrongCount = null,Object? isFavorite = null,Object? inWrongBook = null,Object? lastStudiedAt = freezed,}) {
  return _then(QuestionProgress(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,mastery: null == mastery ? _self.mastery : mastery // ignore: cast_nullable_to_non_nullable
as MasteryLevel,easeFactor: null == easeFactor ? _self.easeFactor : easeFactor // ignore: cast_nullable_to_non_nullable
as double,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,nextReviewAt: freezed == nextReviewAt ? _self.nextReviewAt : nextReviewAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,wrongCount: null == wrongCount ? _self.wrongCount : wrongCount // ignore: cast_nullable_to_non_nullable
as int,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,inWrongBook: null == inWrongBook ? _self.inWrongBook : inWrongBook // ignore: cast_nullable_to_non_nullable
as bool,lastStudiedAt: freezed == lastStudiedAt ? _self.lastStudiedAt : lastStudiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionProgress].
extension QuestionProgressPatterns on QuestionProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionProgress value)  $default,){
final _that = this;
switch (_that) {
case _QuestionProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionProgress value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionId,  MasteryLevel mastery,  double easeFactor,  int intervalDays,  int repetitions,  DateTime? nextReviewAt,  DateTime? lastReviewedAt,  int correctCount,  int wrongCount,  bool isFavorite,  bool inWrongBook,  DateTime? lastStudiedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionProgress() when $default != null:
return $default(_that.questionId,_that.mastery,_that.easeFactor,_that.intervalDays,_that.repetitions,_that.nextReviewAt,_that.lastReviewedAt,_that.correctCount,_that.wrongCount,_that.isFavorite,_that.inWrongBook,_that.lastStudiedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionId,  MasteryLevel mastery,  double easeFactor,  int intervalDays,  int repetitions,  DateTime? nextReviewAt,  DateTime? lastReviewedAt,  int correctCount,  int wrongCount,  bool isFavorite,  bool inWrongBook,  DateTime? lastStudiedAt)  $default,) {final _that = this;
switch (_that) {
case _QuestionProgress():
return $default(_that.questionId,_that.mastery,_that.easeFactor,_that.intervalDays,_that.repetitions,_that.nextReviewAt,_that.lastReviewedAt,_that.correctCount,_that.wrongCount,_that.isFavorite,_that.inWrongBook,_that.lastStudiedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionId,  MasteryLevel mastery,  double easeFactor,  int intervalDays,  int repetitions,  DateTime? nextReviewAt,  DateTime? lastReviewedAt,  int correctCount,  int wrongCount,  bool isFavorite,  bool inWrongBook,  DateTime? lastStudiedAt)?  $default,) {final _that = this;
switch (_that) {
case _QuestionProgress() when $default != null:
return $default(_that.questionId,_that.mastery,_that.easeFactor,_that.intervalDays,_that.repetitions,_that.nextReviewAt,_that.lastReviewedAt,_that.correctCount,_that.wrongCount,_that.isFavorite,_that.inWrongBook,_that.lastStudiedAt);case _:
  return null;

}
}

}

/// @nodoc


class _QuestionProgress extends QuestionProgress {
  const _QuestionProgress({required this.questionId, this.mastery = MasteryLevel.none, this.easeFactor = 2.5, this.intervalDays = 0, this.repetitions = 0, this.nextReviewAt, this.lastReviewedAt, this.correctCount = 0, this.wrongCount = 0, this.isFavorite = false, this.inWrongBook = false, this.lastStudiedAt}): super._();
  

@override final  String questionId;
@override@JsonKey() final  MasteryLevel mastery;
@override@JsonKey() final  double easeFactor;
@override@JsonKey() final  int intervalDays;
@override@JsonKey() final  int repetitions;
@override final  DateTime? nextReviewAt;
@override final  DateTime? lastReviewedAt;
@override@JsonKey() final  int correctCount;
@override@JsonKey() final  int wrongCount;
@override@JsonKey() final  bool isFavorite;
@override@JsonKey() final  bool inWrongBook;
@override final  DateTime? lastStudiedAt;

/// Create a copy of QuestionProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionProgressCopyWith<_QuestionProgress> get copyWith => __$QuestionProgressCopyWithImpl<_QuestionProgress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionProgress&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.mastery, mastery) || other.mastery == mastery)&&(identical(other.easeFactor, easeFactor) || other.easeFactor == easeFactor)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.nextReviewAt, nextReviewAt) || other.nextReviewAt == nextReviewAt)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.wrongCount, wrongCount) || other.wrongCount == wrongCount)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.inWrongBook, inWrongBook) || other.inWrongBook == inWrongBook)&&(identical(other.lastStudiedAt, lastStudiedAt) || other.lastStudiedAt == lastStudiedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,questionId,mastery,easeFactor,intervalDays,repetitions,nextReviewAt,lastReviewedAt,correctCount,wrongCount,isFavorite,inWrongBook,lastStudiedAt);
}

@override
String toString() {
    return 'QuestionProgress(questionId: $questionId, mastery: $mastery, easeFactor: $easeFactor, intervalDays: $intervalDays, repetitions: $repetitions, nextReviewAt: $nextReviewAt, lastReviewedAt: $lastReviewedAt, correctCount: $correctCount, wrongCount: $wrongCount, isFavorite: $isFavorite, inWrongBook: $inWrongBook, lastStudiedAt: $lastStudiedAt)';
}


}

/// @nodoc
abstract mixin class _$QuestionProgressCopyWith<$Res> implements $QuestionProgressCopyWith<$Res> {
  factory _$QuestionProgressCopyWith(_QuestionProgress value, $Res Function(_QuestionProgress) _then) = __$QuestionProgressCopyWithImpl;
@override @useResult
$Res call({
 String questionId, MasteryLevel mastery, double easeFactor, int intervalDays, int repetitions, DateTime? nextReviewAt, DateTime? lastReviewedAt, int correctCount, int wrongCount, bool isFavorite, bool inWrongBook, DateTime? lastStudiedAt
});




}
/// @nodoc
class __$QuestionProgressCopyWithImpl<$Res>
    implements _$QuestionProgressCopyWith<$Res> {
  __$QuestionProgressCopyWithImpl(this._self, this._then);

  final _QuestionProgress _self;
  final $Res Function(_QuestionProgress) _then;

/// Create a copy of QuestionProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionId = null,Object? mastery = null,Object? easeFactor = null,Object? intervalDays = null,Object? repetitions = null,Object? nextReviewAt = freezed,Object? lastReviewedAt = freezed,Object? correctCount = null,Object? wrongCount = null,Object? isFavorite = null,Object? inWrongBook = null,Object? lastStudiedAt = freezed,}) {
  return _then(_QuestionProgress(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,mastery: null == mastery ? _self.mastery : mastery // ignore: cast_nullable_to_non_nullable
as MasteryLevel,easeFactor: null == easeFactor ? _self.easeFactor : easeFactor // ignore: cast_nullable_to_non_nullable
as double,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,nextReviewAt: freezed == nextReviewAt ? _self.nextReviewAt : nextReviewAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,wrongCount: null == wrongCount ? _self.wrongCount : wrongCount // ignore: cast_nullable_to_non_nullable
as int,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,inWrongBook: null == inWrongBook ? _self.inWrongBook : inWrongBook // ignore: cast_nullable_to_non_nullable
as bool,lastStudiedAt: freezed == lastStudiedAt ? _self.lastStudiedAt : lastStudiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$StudyRecord {

 int get id; String get questionId; StudyMode get mode; DateTime get studiedAt; bool? get isCorrect; List<String> get selectedKeys; int get durationSeconds; int? get sessionId;
/// Create a copy of StudyRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudyRecordCopyWith<StudyRecord> get copyWith => _$StudyRecordCopyWithImpl<StudyRecord>(this as StudyRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StudyRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudyRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.questionId, _this.questionId) || other.questionId == _this.questionId)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.studiedAt, _this.studiedAt) || other.studiedAt == _this.studiedAt)&&(identical(other.isCorrect, _this.isCorrect) || other.isCorrect == _this.isCorrect)&&const DeepCollectionEquality().equals(other.selectedKeys, _this.selectedKeys)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId));
}


@override
int get hashCode {
  final _this = this as StudyRecord;
  return Object.hash(runtimeType,_this.id,_this.questionId,_this.mode,_this.studiedAt,_this.isCorrect,const DeepCollectionEquality().hash(_this.selectedKeys),_this.durationSeconds,_this.sessionId);
}

@override
String toString() {
  final _this = this as StudyRecord;
  return 'StudyRecord(id: ${_this.id}, questionId: ${_this.questionId}, mode: ${_this.mode}, studiedAt: ${_this.studiedAt}, isCorrect: ${_this.isCorrect}, selectedKeys: ${_this.selectedKeys}, durationSeconds: ${_this.durationSeconds}, sessionId: ${_this.sessionId})';
}


}

/// @nodoc
abstract mixin class $StudyRecordCopyWith<$Res>  {
  factory $StudyRecordCopyWith(StudyRecord value, $Res Function(StudyRecord) _then) = _$StudyRecordCopyWithImpl;
@useResult
$Res call({
 int id, String questionId, StudyMode mode, DateTime studiedAt, bool? isCorrect, List<String> selectedKeys, int durationSeconds, int? sessionId
});




}
/// @nodoc
class _$StudyRecordCopyWithImpl<$Res>
    implements $StudyRecordCopyWith<$Res> {
  _$StudyRecordCopyWithImpl(this._self, this._then);

  final StudyRecord _self;
  final $Res Function(StudyRecord) _then;

/// Create a copy of StudyRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? questionId = null,Object? mode = null,Object? studiedAt = null,Object? isCorrect = freezed,Object? selectedKeys = null,Object? durationSeconds = null,Object? sessionId = freezed,}) {
  return _then(StudyRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as StudyMode,studiedAt: null == studiedAt ? _self.studiedAt : studiedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,selectedKeys: null == selectedKeys ? _self.selectedKeys : selectedKeys // ignore: cast_nullable_to_non_nullable
as List<String>,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StudyRecord].
extension StudyRecordPatterns on StudyRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudyRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudyRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudyRecord value)  $default,){
final _that = this;
switch (_that) {
case _StudyRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudyRecord value)?  $default,){
final _that = this;
switch (_that) {
case _StudyRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String questionId,  StudyMode mode,  DateTime studiedAt,  bool? isCorrect,  List<String> selectedKeys,  int durationSeconds,  int? sessionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudyRecord() when $default != null:
return $default(_that.id,_that.questionId,_that.mode,_that.studiedAt,_that.isCorrect,_that.selectedKeys,_that.durationSeconds,_that.sessionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String questionId,  StudyMode mode,  DateTime studiedAt,  bool? isCorrect,  List<String> selectedKeys,  int durationSeconds,  int? sessionId)  $default,) {final _that = this;
switch (_that) {
case _StudyRecord():
return $default(_that.id,_that.questionId,_that.mode,_that.studiedAt,_that.isCorrect,_that.selectedKeys,_that.durationSeconds,_that.sessionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String questionId,  StudyMode mode,  DateTime studiedAt,  bool? isCorrect,  List<String> selectedKeys,  int durationSeconds,  int? sessionId)?  $default,) {final _that = this;
switch (_that) {
case _StudyRecord() when $default != null:
return $default(_that.id,_that.questionId,_that.mode,_that.studiedAt,_that.isCorrect,_that.selectedKeys,_that.durationSeconds,_that.sessionId);case _:
  return null;

}
}

}

/// @nodoc


class _StudyRecord implements StudyRecord {
  const _StudyRecord({required this.id, required this.questionId, required this.mode, required this.studiedAt, this.isCorrect,  List<String> selectedKeys = const <String>[], this.durationSeconds = 0, this.sessionId}): _selectedKeys = selectedKeys;
  

@override final  int id;
@override final  String questionId;
@override final  StudyMode mode;
@override final  DateTime studiedAt;
@override final  bool? isCorrect;
 final  List<String> _selectedKeys;
@override@JsonKey() List<String> get selectedKeys {
  if (_selectedKeys is EqualUnmodifiableListView) return _selectedKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedKeys);
}

@override@JsonKey() final  int durationSeconds;
@override final  int? sessionId;

/// Create a copy of StudyRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudyRecordCopyWith<_StudyRecord> get copyWith => __$StudyRecordCopyWithImpl<_StudyRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudyRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.studiedAt, studiedAt) || other.studiedAt == studiedAt)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&const DeepCollectionEquality().equals(other.selectedKeys, _selectedKeys)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,questionId,mode,studiedAt,isCorrect,const DeepCollectionEquality().hash(_selectedKeys),durationSeconds,sessionId);
}

@override
String toString() {
    return 'StudyRecord(id: $id, questionId: $questionId, mode: $mode, studiedAt: $studiedAt, isCorrect: $isCorrect, selectedKeys: $selectedKeys, durationSeconds: $durationSeconds, sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class _$StudyRecordCopyWith<$Res> implements $StudyRecordCopyWith<$Res> {
  factory _$StudyRecordCopyWith(_StudyRecord value, $Res Function(_StudyRecord) _then) = __$StudyRecordCopyWithImpl;
@override @useResult
$Res call({
 int id, String questionId, StudyMode mode, DateTime studiedAt, bool? isCorrect, List<String> selectedKeys, int durationSeconds, int? sessionId
});




}
/// @nodoc
class __$StudyRecordCopyWithImpl<$Res>
    implements _$StudyRecordCopyWith<$Res> {
  __$StudyRecordCopyWithImpl(this._self, this._then);

  final _StudyRecord _self;
  final $Res Function(_StudyRecord) _then;

/// Create a copy of StudyRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? questionId = null,Object? mode = null,Object? studiedAt = null,Object? isCorrect = freezed,Object? selectedKeys = null,Object? durationSeconds = null,Object? sessionId = freezed,}) {
  return _then(_StudyRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as StudyMode,studiedAt: null == studiedAt ? _self.studiedAt : studiedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,selectedKeys: null == selectedKeys ? _self._selectedKeys : selectedKeys // ignore: cast_nullable_to_non_nullable
as List<String>,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$StudySession {

 int get id; StudyMode get mode; String get scope; String get title; DateTime get startedAt; DateTime? get endedAt; int get totalQuestions; int get correctCount;
/// Create a copy of StudySession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudySessionCopyWith<StudySession> get copyWith => _$StudySessionCopyWithImpl<StudySession>(this as StudySession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StudySession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudySession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.totalQuestions, _this.totalQuestions) || other.totalQuestions == _this.totalQuestions)&&(identical(other.correctCount, _this.correctCount) || other.correctCount == _this.correctCount));
}


@override
int get hashCode {
  final _this = this as StudySession;
  return Object.hash(runtimeType,_this.id,_this.mode,_this.scope,_this.title,_this.startedAt,_this.endedAt,_this.totalQuestions,_this.correctCount);
}

@override
String toString() {
  final _this = this as StudySession;
  return 'StudySession(id: ${_this.id}, mode: ${_this.mode}, scope: ${_this.scope}, title: ${_this.title}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, totalQuestions: ${_this.totalQuestions}, correctCount: ${_this.correctCount})';
}


}

/// @nodoc
abstract mixin class $StudySessionCopyWith<$Res>  {
  factory $StudySessionCopyWith(StudySession value, $Res Function(StudySession) _then) = _$StudySessionCopyWithImpl;
@useResult
$Res call({
 int id, StudyMode mode, String scope, String title, DateTime startedAt, DateTime? endedAt, int totalQuestions, int correctCount
});




}
/// @nodoc
class _$StudySessionCopyWithImpl<$Res>
    implements $StudySessionCopyWith<$Res> {
  _$StudySessionCopyWithImpl(this._self, this._then);

  final StudySession _self;
  final $Res Function(StudySession) _then;

/// Create a copy of StudySession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? mode = null,Object? scope = null,Object? title = null,Object? startedAt = null,Object? endedAt = freezed,Object? totalQuestions = null,Object? correctCount = null,}) {
  return _then(StudySession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as StudyMode,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StudySession].
extension StudySessionPatterns on StudySession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudySession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudySession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudySession value)  $default,){
final _that = this;
switch (_that) {
case _StudySession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudySession value)?  $default,){
final _that = this;
switch (_that) {
case _StudySession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  StudyMode mode,  String scope,  String title,  DateTime startedAt,  DateTime? endedAt,  int totalQuestions,  int correctCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudySession() when $default != null:
return $default(_that.id,_that.mode,_that.scope,_that.title,_that.startedAt,_that.endedAt,_that.totalQuestions,_that.correctCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  StudyMode mode,  String scope,  String title,  DateTime startedAt,  DateTime? endedAt,  int totalQuestions,  int correctCount)  $default,) {final _that = this;
switch (_that) {
case _StudySession():
return $default(_that.id,_that.mode,_that.scope,_that.title,_that.startedAt,_that.endedAt,_that.totalQuestions,_that.correctCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  StudyMode mode,  String scope,  String title,  DateTime startedAt,  DateTime? endedAt,  int totalQuestions,  int correctCount)?  $default,) {final _that = this;
switch (_that) {
case _StudySession() when $default != null:
return $default(_that.id,_that.mode,_that.scope,_that.title,_that.startedAt,_that.endedAt,_that.totalQuestions,_that.correctCount);case _:
  return null;

}
}

}

/// @nodoc


class _StudySession implements StudySession {
  const _StudySession({required this.id, required this.mode, required this.scope, required this.title, required this.startedAt, this.endedAt, this.totalQuestions = 0, this.correctCount = 0});
  

@override final  int id;
@override final  StudyMode mode;
@override final  String scope;
@override final  String title;
@override final  DateTime startedAt;
@override final  DateTime? endedAt;
@override@JsonKey() final  int totalQuestions;
@override@JsonKey() final  int correctCount;

/// Create a copy of StudySession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudySessionCopyWith<_StudySession> get copyWith => __$StudySessionCopyWithImpl<_StudySession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudySession&&(identical(other.id, id) || other.id == id)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.title, title) || other.title == title)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,mode,scope,title,startedAt,endedAt,totalQuestions,correctCount);
}

@override
String toString() {
    return 'StudySession(id: $id, mode: $mode, scope: $scope, title: $title, startedAt: $startedAt, endedAt: $endedAt, totalQuestions: $totalQuestions, correctCount: $correctCount)';
}


}

/// @nodoc
abstract mixin class _$StudySessionCopyWith<$Res> implements $StudySessionCopyWith<$Res> {
  factory _$StudySessionCopyWith(_StudySession value, $Res Function(_StudySession) _then) = __$StudySessionCopyWithImpl;
@override @useResult
$Res call({
 int id, StudyMode mode, String scope, String title, DateTime startedAt, DateTime? endedAt, int totalQuestions, int correctCount
});




}
/// @nodoc
class __$StudySessionCopyWithImpl<$Res>
    implements _$StudySessionCopyWith<$Res> {
  __$StudySessionCopyWithImpl(this._self, this._then);

  final _StudySession _self;
  final $Res Function(_StudySession) _then;

/// Create a copy of StudySession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? mode = null,Object? scope = null,Object? title = null,Object? startedAt = null,Object? endedAt = freezed,Object? totalQuestions = null,Object? correctCount = null,}) {
  return _then(_StudySession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as StudyMode,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$StudyStats {

 int get totalQuestions; int get studiedQuestions; int get masteredQuestions; int get dueCount; int get wrongCount; int get favoriteCount; int get todayStudied; int get todayCorrect; int get todayRecallCount; int get todayChoiceCount; int get todaySeconds; int get totalSeconds; int get streakDays; Map<String, int> get categoryStudied; Map<String, int> get categoryTotal;
/// Create a copy of StudyStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudyStatsCopyWith<StudyStats> get copyWith => _$StudyStatsCopyWithImpl<StudyStats>(this as StudyStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StudyStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudyStats&&(identical(other.totalQuestions, _this.totalQuestions) || other.totalQuestions == _this.totalQuestions)&&(identical(other.studiedQuestions, _this.studiedQuestions) || other.studiedQuestions == _this.studiedQuestions)&&(identical(other.masteredQuestions, _this.masteredQuestions) || other.masteredQuestions == _this.masteredQuestions)&&(identical(other.dueCount, _this.dueCount) || other.dueCount == _this.dueCount)&&(identical(other.wrongCount, _this.wrongCount) || other.wrongCount == _this.wrongCount)&&(identical(other.favoriteCount, _this.favoriteCount) || other.favoriteCount == _this.favoriteCount)&&(identical(other.todayStudied, _this.todayStudied) || other.todayStudied == _this.todayStudied)&&(identical(other.todayCorrect, _this.todayCorrect) || other.todayCorrect == _this.todayCorrect)&&(identical(other.todayRecallCount, _this.todayRecallCount) || other.todayRecallCount == _this.todayRecallCount)&&(identical(other.todayChoiceCount, _this.todayChoiceCount) || other.todayChoiceCount == _this.todayChoiceCount)&&(identical(other.todaySeconds, _this.todaySeconds) || other.todaySeconds == _this.todaySeconds)&&(identical(other.totalSeconds, _this.totalSeconds) || other.totalSeconds == _this.totalSeconds)&&(identical(other.streakDays, _this.streakDays) || other.streakDays == _this.streakDays)&&const DeepCollectionEquality().equals(other.categoryStudied, _this.categoryStudied)&&const DeepCollectionEquality().equals(other.categoryTotal, _this.categoryTotal));
}


@override
int get hashCode {
  final _this = this as StudyStats;
  return Object.hash(runtimeType,_this.totalQuestions,_this.studiedQuestions,_this.masteredQuestions,_this.dueCount,_this.wrongCount,_this.favoriteCount,_this.todayStudied,_this.todayCorrect,_this.todayRecallCount,_this.todayChoiceCount,_this.todaySeconds,_this.totalSeconds,_this.streakDays,const DeepCollectionEquality().hash(_this.categoryStudied),const DeepCollectionEquality().hash(_this.categoryTotal));
}

@override
String toString() {
  final _this = this as StudyStats;
  return 'StudyStats(totalQuestions: ${_this.totalQuestions}, studiedQuestions: ${_this.studiedQuestions}, masteredQuestions: ${_this.masteredQuestions}, dueCount: ${_this.dueCount}, wrongCount: ${_this.wrongCount}, favoriteCount: ${_this.favoriteCount}, todayStudied: ${_this.todayStudied}, todayCorrect: ${_this.todayCorrect}, todayRecallCount: ${_this.todayRecallCount}, todayChoiceCount: ${_this.todayChoiceCount}, todaySeconds: ${_this.todaySeconds}, totalSeconds: ${_this.totalSeconds}, streakDays: ${_this.streakDays}, categoryStudied: ${_this.categoryStudied}, categoryTotal: ${_this.categoryTotal})';
}


}

/// @nodoc
abstract mixin class $StudyStatsCopyWith<$Res>  {
  factory $StudyStatsCopyWith(StudyStats value, $Res Function(StudyStats) _then) = _$StudyStatsCopyWithImpl;
@useResult
$Res call({
 int totalQuestions, int studiedQuestions, int masteredQuestions, int dueCount, int wrongCount, int favoriteCount, int todayStudied, int todayCorrect, int todayRecallCount, int todayChoiceCount, int todaySeconds, int totalSeconds, int streakDays, Map<String, int> categoryStudied, Map<String, int> categoryTotal
});




}
/// @nodoc
class _$StudyStatsCopyWithImpl<$Res>
    implements $StudyStatsCopyWith<$Res> {
  _$StudyStatsCopyWithImpl(this._self, this._then);

  final StudyStats _self;
  final $Res Function(StudyStats) _then;

/// Create a copy of StudyStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalQuestions = null,Object? studiedQuestions = null,Object? masteredQuestions = null,Object? dueCount = null,Object? wrongCount = null,Object? favoriteCount = null,Object? todayStudied = null,Object? todayCorrect = null,Object? todayRecallCount = null,Object? todayChoiceCount = null,Object? todaySeconds = null,Object? totalSeconds = null,Object? streakDays = null,Object? categoryStudied = null,Object? categoryTotal = null,}) {
  return _then(StudyStats(
totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,studiedQuestions: null == studiedQuestions ? _self.studiedQuestions : studiedQuestions // ignore: cast_nullable_to_non_nullable
as int,masteredQuestions: null == masteredQuestions ? _self.masteredQuestions : masteredQuestions // ignore: cast_nullable_to_non_nullable
as int,dueCount: null == dueCount ? _self.dueCount : dueCount // ignore: cast_nullable_to_non_nullable
as int,wrongCount: null == wrongCount ? _self.wrongCount : wrongCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,todayStudied: null == todayStudied ? _self.todayStudied : todayStudied // ignore: cast_nullable_to_non_nullable
as int,todayCorrect: null == todayCorrect ? _self.todayCorrect : todayCorrect // ignore: cast_nullable_to_non_nullable
as int,todayRecallCount: null == todayRecallCount ? _self.todayRecallCount : todayRecallCount // ignore: cast_nullable_to_non_nullable
as int,todayChoiceCount: null == todayChoiceCount ? _self.todayChoiceCount : todayChoiceCount // ignore: cast_nullable_to_non_nullable
as int,todaySeconds: null == todaySeconds ? _self.todaySeconds : todaySeconds // ignore: cast_nullable_to_non_nullable
as int,totalSeconds: null == totalSeconds ? _self.totalSeconds : totalSeconds // ignore: cast_nullable_to_non_nullable
as int,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,categoryStudied: null == categoryStudied ? _self.categoryStudied : categoryStudied // ignore: cast_nullable_to_non_nullable
as Map<String, int>,categoryTotal: null == categoryTotal ? _self.categoryTotal : categoryTotal // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [StudyStats].
extension StudyStatsPatterns on StudyStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudyStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudyStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudyStats value)  $default,){
final _that = this;
switch (_that) {
case _StudyStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudyStats value)?  $default,){
final _that = this;
switch (_that) {
case _StudyStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalQuestions,  int studiedQuestions,  int masteredQuestions,  int dueCount,  int wrongCount,  int favoriteCount,  int todayStudied,  int todayCorrect,  int todayRecallCount,  int todayChoiceCount,  int todaySeconds,  int totalSeconds,  int streakDays,  Map<String, int> categoryStudied,  Map<String, int> categoryTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudyStats() when $default != null:
return $default(_that.totalQuestions,_that.studiedQuestions,_that.masteredQuestions,_that.dueCount,_that.wrongCount,_that.favoriteCount,_that.todayStudied,_that.todayCorrect,_that.todayRecallCount,_that.todayChoiceCount,_that.todaySeconds,_that.totalSeconds,_that.streakDays,_that.categoryStudied,_that.categoryTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalQuestions,  int studiedQuestions,  int masteredQuestions,  int dueCount,  int wrongCount,  int favoriteCount,  int todayStudied,  int todayCorrect,  int todayRecallCount,  int todayChoiceCount,  int todaySeconds,  int totalSeconds,  int streakDays,  Map<String, int> categoryStudied,  Map<String, int> categoryTotal)  $default,) {final _that = this;
switch (_that) {
case _StudyStats():
return $default(_that.totalQuestions,_that.studiedQuestions,_that.masteredQuestions,_that.dueCount,_that.wrongCount,_that.favoriteCount,_that.todayStudied,_that.todayCorrect,_that.todayRecallCount,_that.todayChoiceCount,_that.todaySeconds,_that.totalSeconds,_that.streakDays,_that.categoryStudied,_that.categoryTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalQuestions,  int studiedQuestions,  int masteredQuestions,  int dueCount,  int wrongCount,  int favoriteCount,  int todayStudied,  int todayCorrect,  int todayRecallCount,  int todayChoiceCount,  int todaySeconds,  int totalSeconds,  int streakDays,  Map<String, int> categoryStudied,  Map<String, int> categoryTotal)?  $default,) {final _that = this;
switch (_that) {
case _StudyStats() when $default != null:
return $default(_that.totalQuestions,_that.studiedQuestions,_that.masteredQuestions,_that.dueCount,_that.wrongCount,_that.favoriteCount,_that.todayStudied,_that.todayCorrect,_that.todayRecallCount,_that.todayChoiceCount,_that.todaySeconds,_that.totalSeconds,_that.streakDays,_that.categoryStudied,_that.categoryTotal);case _:
  return null;

}
}

}

/// @nodoc


class _StudyStats extends StudyStats {
  const _StudyStats({this.totalQuestions = 0, this.studiedQuestions = 0, this.masteredQuestions = 0, this.dueCount = 0, this.wrongCount = 0, this.favoriteCount = 0, this.todayStudied = 0, this.todayCorrect = 0, this.todayRecallCount = 0, this.todayChoiceCount = 0, this.todaySeconds = 0, this.totalSeconds = 0, this.streakDays = 0,  Map<String, int> categoryStudied = const <String, int>{},  Map<String, int> categoryTotal = const <String, int>{}}): _categoryStudied = categoryStudied,_categoryTotal = categoryTotal,super._();
  

@override@JsonKey() final  int totalQuestions;
@override@JsonKey() final  int studiedQuestions;
@override@JsonKey() final  int masteredQuestions;
@override@JsonKey() final  int dueCount;
@override@JsonKey() final  int wrongCount;
@override@JsonKey() final  int favoriteCount;
@override@JsonKey() final  int todayStudied;
@override@JsonKey() final  int todayCorrect;
@override@JsonKey() final  int todayRecallCount;
@override@JsonKey() final  int todayChoiceCount;
@override@JsonKey() final  int todaySeconds;
@override@JsonKey() final  int totalSeconds;
@override@JsonKey() final  int streakDays;
 final  Map<String, int> _categoryStudied;
@override@JsonKey() Map<String, int> get categoryStudied {
  if (_categoryStudied is EqualUnmodifiableMapView) return _categoryStudied;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_categoryStudied);
}

 final  Map<String, int> _categoryTotal;
@override@JsonKey() Map<String, int> get categoryTotal {
  if (_categoryTotal is EqualUnmodifiableMapView) return _categoryTotal;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_categoryTotal);
}


/// Create a copy of StudyStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudyStatsCopyWith<_StudyStats> get copyWith => __$StudyStatsCopyWithImpl<_StudyStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudyStats&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.studiedQuestions, studiedQuestions) || other.studiedQuestions == studiedQuestions)&&(identical(other.masteredQuestions, masteredQuestions) || other.masteredQuestions == masteredQuestions)&&(identical(other.dueCount, dueCount) || other.dueCount == dueCount)&&(identical(other.wrongCount, wrongCount) || other.wrongCount == wrongCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.todayStudied, todayStudied) || other.todayStudied == todayStudied)&&(identical(other.todayCorrect, todayCorrect) || other.todayCorrect == todayCorrect)&&(identical(other.todayRecallCount, todayRecallCount) || other.todayRecallCount == todayRecallCount)&&(identical(other.todayChoiceCount, todayChoiceCount) || other.todayChoiceCount == todayChoiceCount)&&(identical(other.todaySeconds, todaySeconds) || other.todaySeconds == todaySeconds)&&(identical(other.totalSeconds, totalSeconds) || other.totalSeconds == totalSeconds)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&const DeepCollectionEquality().equals(other.categoryStudied, _categoryStudied)&&const DeepCollectionEquality().equals(other.categoryTotal, _categoryTotal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalQuestions,studiedQuestions,masteredQuestions,dueCount,wrongCount,favoriteCount,todayStudied,todayCorrect,todayRecallCount,todayChoiceCount,todaySeconds,totalSeconds,streakDays,const DeepCollectionEquality().hash(_categoryStudied),const DeepCollectionEquality().hash(_categoryTotal));
}

@override
String toString() {
    return 'StudyStats(totalQuestions: $totalQuestions, studiedQuestions: $studiedQuestions, masteredQuestions: $masteredQuestions, dueCount: $dueCount, wrongCount: $wrongCount, favoriteCount: $favoriteCount, todayStudied: $todayStudied, todayCorrect: $todayCorrect, todayRecallCount: $todayRecallCount, todayChoiceCount: $todayChoiceCount, todaySeconds: $todaySeconds, totalSeconds: $totalSeconds, streakDays: $streakDays, categoryStudied: $categoryStudied, categoryTotal: $categoryTotal)';
}


}

/// @nodoc
abstract mixin class _$StudyStatsCopyWith<$Res> implements $StudyStatsCopyWith<$Res> {
  factory _$StudyStatsCopyWith(_StudyStats value, $Res Function(_StudyStats) _then) = __$StudyStatsCopyWithImpl;
@override @useResult
$Res call({
 int totalQuestions, int studiedQuestions, int masteredQuestions, int dueCount, int wrongCount, int favoriteCount, int todayStudied, int todayCorrect, int todayRecallCount, int todayChoiceCount, int todaySeconds, int totalSeconds, int streakDays, Map<String, int> categoryStudied, Map<String, int> categoryTotal
});




}
/// @nodoc
class __$StudyStatsCopyWithImpl<$Res>
    implements _$StudyStatsCopyWith<$Res> {
  __$StudyStatsCopyWithImpl(this._self, this._then);

  final _StudyStats _self;
  final $Res Function(_StudyStats) _then;

/// Create a copy of StudyStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalQuestions = null,Object? studiedQuestions = null,Object? masteredQuestions = null,Object? dueCount = null,Object? wrongCount = null,Object? favoriteCount = null,Object? todayStudied = null,Object? todayCorrect = null,Object? todayRecallCount = null,Object? todayChoiceCount = null,Object? todaySeconds = null,Object? totalSeconds = null,Object? streakDays = null,Object? categoryStudied = null,Object? categoryTotal = null,}) {
  return _then(_StudyStats(
totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,studiedQuestions: null == studiedQuestions ? _self.studiedQuestions : studiedQuestions // ignore: cast_nullable_to_non_nullable
as int,masteredQuestions: null == masteredQuestions ? _self.masteredQuestions : masteredQuestions // ignore: cast_nullable_to_non_nullable
as int,dueCount: null == dueCount ? _self.dueCount : dueCount // ignore: cast_nullable_to_non_nullable
as int,wrongCount: null == wrongCount ? _self.wrongCount : wrongCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,todayStudied: null == todayStudied ? _self.todayStudied : todayStudied // ignore: cast_nullable_to_non_nullable
as int,todayCorrect: null == todayCorrect ? _self.todayCorrect : todayCorrect // ignore: cast_nullable_to_non_nullable
as int,todayRecallCount: null == todayRecallCount ? _self.todayRecallCount : todayRecallCount // ignore: cast_nullable_to_non_nullable
as int,todayChoiceCount: null == todayChoiceCount ? _self.todayChoiceCount : todayChoiceCount // ignore: cast_nullable_to_non_nullable
as int,todaySeconds: null == todaySeconds ? _self.todaySeconds : todaySeconds // ignore: cast_nullable_to_non_nullable
as int,totalSeconds: null == totalSeconds ? _self.totalSeconds : totalSeconds // ignore: cast_nullable_to_non_nullable
as int,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,categoryStudied: null == categoryStudied ? _self._categoryStudied : categoryStudied // ignore: cast_nullable_to_non_nullable
as Map<String, int>,categoryTotal: null == categoryTotal ? _self._categoryTotal : categoryTotal // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
