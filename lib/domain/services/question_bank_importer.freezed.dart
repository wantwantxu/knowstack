// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_bank_importer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportResult {

 List<String> get importedPacks; List<String> get skippedPacks; int get importedQuestions; List<String> get errors; List<String> get warnings;
/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportResultCopyWith<ImportResult> get copyWith => _$ImportResultCopyWithImpl<ImportResult>(this as ImportResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportResult&&const DeepCollectionEquality().equals(other.importedPacks, _this.importedPacks)&&const DeepCollectionEquality().equals(other.skippedPacks, _this.skippedPacks)&&(identical(other.importedQuestions, _this.importedQuestions) || other.importedQuestions == _this.importedQuestions)&&const DeepCollectionEquality().equals(other.errors, _this.errors)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings));
}


@override
int get hashCode {
  final _this = this as ImportResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.importedPacks),const DeepCollectionEquality().hash(_this.skippedPacks),_this.importedQuestions,const DeepCollectionEquality().hash(_this.errors),const DeepCollectionEquality().hash(_this.warnings));
}

@override
String toString() {
  final _this = this as ImportResult;
  return 'ImportResult(importedPacks: ${_this.importedPacks}, skippedPacks: ${_this.skippedPacks}, importedQuestions: ${_this.importedQuestions}, errors: ${_this.errors}, warnings: ${_this.warnings})';
}


}

/// @nodoc
abstract mixin class $ImportResultCopyWith<$Res>  {
  factory $ImportResultCopyWith(ImportResult value, $Res Function(ImportResult) _then) = _$ImportResultCopyWithImpl;
@useResult
$Res call({
 List<String> importedPacks, List<String> skippedPacks, int importedQuestions, List<String> errors, List<String> warnings
});




}
/// @nodoc
class _$ImportResultCopyWithImpl<$Res>
    implements $ImportResultCopyWith<$Res> {
  _$ImportResultCopyWithImpl(this._self, this._then);

  final ImportResult _self;
  final $Res Function(ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? importedPacks = null,Object? skippedPacks = null,Object? importedQuestions = null,Object? errors = null,Object? warnings = null,}) {
  return _then(ImportResult(
importedPacks: null == importedPacks ? _self.importedPacks : importedPacks // ignore: cast_nullable_to_non_nullable
as List<String>,skippedPacks: null == skippedPacks ? _self.skippedPacks : skippedPacks // ignore: cast_nullable_to_non_nullable
as List<String>,importedQuestions: null == importedQuestions ? _self.importedQuestions : importedQuestions // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportResult].
extension ImportResultPatterns on ImportResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportResult value)  $default,){
final _that = this;
switch (_that) {
case _ImportResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> importedPacks,  List<String> skippedPacks,  int importedQuestions,  List<String> errors,  List<String> warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.importedPacks,_that.skippedPacks,_that.importedQuestions,_that.errors,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> importedPacks,  List<String> skippedPacks,  int importedQuestions,  List<String> errors,  List<String> warnings)  $default,) {final _that = this;
switch (_that) {
case _ImportResult():
return $default(_that.importedPacks,_that.skippedPacks,_that.importedQuestions,_that.errors,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> importedPacks,  List<String> skippedPacks,  int importedQuestions,  List<String> errors,  List<String> warnings)?  $default,) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.importedPacks,_that.skippedPacks,_that.importedQuestions,_that.errors,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc


class _ImportResult extends ImportResult {
  const _ImportResult({ List<String> importedPacks = const <String>[],  List<String> skippedPacks = const <String>[], this.importedQuestions = 0,  List<String> errors = const <String>[],  List<String> warnings = const <String>[]}): _importedPacks = importedPacks,_skippedPacks = skippedPacks,_errors = errors,_warnings = warnings,super._();
  

 final  List<String> _importedPacks;
@override@JsonKey() List<String> get importedPacks {
  if (_importedPacks is EqualUnmodifiableListView) return _importedPacks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_importedPacks);
}

 final  List<String> _skippedPacks;
@override@JsonKey() List<String> get skippedPacks {
  if (_skippedPacks is EqualUnmodifiableListView) return _skippedPacks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skippedPacks);
}

@override@JsonKey() final  int importedQuestions;
 final  List<String> _errors;
@override@JsonKey() List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}

 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}


/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportResultCopyWith<_ImportResult> get copyWith => __$ImportResultCopyWithImpl<_ImportResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportResult&&const DeepCollectionEquality().equals(other.importedPacks, _importedPacks)&&const DeepCollectionEquality().equals(other.skippedPacks, _skippedPacks)&&(identical(other.importedQuestions, importedQuestions) || other.importedQuestions == importedQuestions)&&const DeepCollectionEquality().equals(other.errors, _errors)&&const DeepCollectionEquality().equals(other.warnings, _warnings));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_importedPacks),const DeepCollectionEquality().hash(_skippedPacks),importedQuestions,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_warnings));
}

@override
String toString() {
    return 'ImportResult(importedPacks: $importedPacks, skippedPacks: $skippedPacks, importedQuestions: $importedQuestions, errors: $errors, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$ImportResultCopyWith<$Res> implements $ImportResultCopyWith<$Res> {
  factory _$ImportResultCopyWith(_ImportResult value, $Res Function(_ImportResult) _then) = __$ImportResultCopyWithImpl;
@override @useResult
$Res call({
 List<String> importedPacks, List<String> skippedPacks, int importedQuestions, List<String> errors, List<String> warnings
});




}
/// @nodoc
class __$ImportResultCopyWithImpl<$Res>
    implements _$ImportResultCopyWith<$Res> {
  __$ImportResultCopyWithImpl(this._self, this._then);

  final _ImportResult _self;
  final $Res Function(_ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? importedPacks = null,Object? skippedPacks = null,Object? importedQuestions = null,Object? errors = null,Object? warnings = null,}) {
  return _then(_ImportResult(
importedPacks: null == importedPacks ? _self._importedPacks : importedPacks // ignore: cast_nullable_to_non_nullable
as List<String>,skippedPacks: null == skippedPacks ? _self._skippedPacks : skippedPacks // ignore: cast_nullable_to_non_nullable
as List<String>,importedQuestions: null == importedQuestions ? _self.importedQuestions : importedQuestions // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
