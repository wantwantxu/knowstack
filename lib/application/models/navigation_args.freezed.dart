// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation_args.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuestionListArgs {

 String get title; QuestionQuery get query; String? get subtitle;
/// Create a copy of QuestionListArgs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionListArgsCopyWith<QuestionListArgs> get copyWith => _$QuestionListArgsCopyWithImpl<QuestionListArgs>(this as QuestionListArgs, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuestionListArgs;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionListArgs&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle));
}


@override
int get hashCode {
  final _this = this as QuestionListArgs;
  return Object.hash(runtimeType,_this.title,_this.query,_this.subtitle);
}

@override
String toString() {
  final _this = this as QuestionListArgs;
  return 'QuestionListArgs(title: ${_this.title}, query: ${_this.query}, subtitle: ${_this.subtitle})';
}


}

/// @nodoc
abstract mixin class $QuestionListArgsCopyWith<$Res>  {
  factory $QuestionListArgsCopyWith(QuestionListArgs value, $Res Function(QuestionListArgs) _then) = _$QuestionListArgsCopyWithImpl;
@useResult
$Res call({
 String title, QuestionQuery query, String? subtitle
});


$QuestionQueryCopyWith<$Res> get query;

}
/// @nodoc
class _$QuestionListArgsCopyWithImpl<$Res>
    implements $QuestionListArgsCopyWith<$Res> {
  _$QuestionListArgsCopyWithImpl(this._self, this._then);

  final QuestionListArgs _self;
  final $Res Function(QuestionListArgs) _then;

/// Create a copy of QuestionListArgs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? query = null,Object? subtitle = freezed,}) {
  return _then(QuestionListArgs(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as QuestionQuery,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of QuestionListArgs
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionQueryCopyWith<$Res> get query {
  
  return $QuestionQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}
}


/// Adds pattern-matching-related methods to [QuestionListArgs].
extension QuestionListArgsPatterns on QuestionListArgs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionListArgs value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionListArgs() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionListArgs value)  $default,){
final _that = this;
switch (_that) {
case _QuestionListArgs():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionListArgs value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionListArgs() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  QuestionQuery query,  String? subtitle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionListArgs() when $default != null:
return $default(_that.title,_that.query,_that.subtitle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  QuestionQuery query,  String? subtitle)  $default,) {final _that = this;
switch (_that) {
case _QuestionListArgs():
return $default(_that.title,_that.query,_that.subtitle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  QuestionQuery query,  String? subtitle)?  $default,) {final _that = this;
switch (_that) {
case _QuestionListArgs() when $default != null:
return $default(_that.title,_that.query,_that.subtitle);case _:
  return null;

}
}

}

/// @nodoc


class _QuestionListArgs implements QuestionListArgs {
  const _QuestionListArgs({required this.title, required this.query, this.subtitle});
  

@override final  String title;
@override final  QuestionQuery query;
@override final  String? subtitle;

/// Create a copy of QuestionListArgs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionListArgsCopyWith<_QuestionListArgs> get copyWith => __$QuestionListArgsCopyWithImpl<_QuestionListArgs>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionListArgs&&(identical(other.title, title) || other.title == title)&&(identical(other.query, query) || other.query == query)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,query,subtitle);
}

@override
String toString() {
    return 'QuestionListArgs(title: $title, query: $query, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class _$QuestionListArgsCopyWith<$Res> implements $QuestionListArgsCopyWith<$Res> {
  factory _$QuestionListArgsCopyWith(_QuestionListArgs value, $Res Function(_QuestionListArgs) _then) = __$QuestionListArgsCopyWithImpl;
@override @useResult
$Res call({
 String title, QuestionQuery query, String? subtitle
});


@override $QuestionQueryCopyWith<$Res> get query;

}
/// @nodoc
class __$QuestionListArgsCopyWithImpl<$Res>
    implements _$QuestionListArgsCopyWith<$Res> {
  __$QuestionListArgsCopyWithImpl(this._self, this._then);

  final _QuestionListArgs _self;
  final $Res Function(_QuestionListArgs) _then;

/// Create a copy of QuestionListArgs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? query = null,Object? subtitle = freezed,}) {
  return _then(_QuestionListArgs(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as QuestionQuery,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of QuestionListArgs
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionQueryCopyWith<$Res> get query {
  
  return $QuestionQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}
}

/// @nodoc
mixin _$PracticeRequest {

 StudyMode get mode; QuestionQuery get query; String get title;
/// Create a copy of PracticeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PracticeRequestCopyWith<PracticeRequest> get copyWith => _$PracticeRequestCopyWithImpl<PracticeRequest>(this as PracticeRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PracticeRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PracticeRequest&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.title, _this.title) || other.title == _this.title));
}


@override
int get hashCode {
  final _this = this as PracticeRequest;
  return Object.hash(runtimeType,_this.mode,_this.query,_this.title);
}

@override
String toString() {
  final _this = this as PracticeRequest;
  return 'PracticeRequest(mode: ${_this.mode}, query: ${_this.query}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $PracticeRequestCopyWith<$Res>  {
  factory $PracticeRequestCopyWith(PracticeRequest value, $Res Function(PracticeRequest) _then) = _$PracticeRequestCopyWithImpl;
@useResult
$Res call({
 StudyMode mode, QuestionQuery query, String title
});


$QuestionQueryCopyWith<$Res> get query;

}
/// @nodoc
class _$PracticeRequestCopyWithImpl<$Res>
    implements $PracticeRequestCopyWith<$Res> {
  _$PracticeRequestCopyWithImpl(this._self, this._then);

  final PracticeRequest _self;
  final $Res Function(PracticeRequest) _then;

/// Create a copy of PracticeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? query = null,Object? title = null,}) {
  return _then(PracticeRequest(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as StudyMode,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as QuestionQuery,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of PracticeRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionQueryCopyWith<$Res> get query {
  
  return $QuestionQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}
}


/// Adds pattern-matching-related methods to [PracticeRequest].
extension PracticeRequestPatterns on PracticeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PracticeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PracticeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PracticeRequest value)  $default,){
final _that = this;
switch (_that) {
case _PracticeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PracticeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PracticeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StudyMode mode,  QuestionQuery query,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PracticeRequest() when $default != null:
return $default(_that.mode,_that.query,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StudyMode mode,  QuestionQuery query,  String title)  $default,) {final _that = this;
switch (_that) {
case _PracticeRequest():
return $default(_that.mode,_that.query,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StudyMode mode,  QuestionQuery query,  String title)?  $default,) {final _that = this;
switch (_that) {
case _PracticeRequest() when $default != null:
return $default(_that.mode,_that.query,_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _PracticeRequest implements PracticeRequest {
  const _PracticeRequest({required this.mode, required this.query, required this.title});
  

@override final  StudyMode mode;
@override final  QuestionQuery query;
@override final  String title;

/// Create a copy of PracticeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PracticeRequestCopyWith<_PracticeRequest> get copyWith => __$PracticeRequestCopyWithImpl<_PracticeRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PracticeRequest&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.query, query) || other.query == query)&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,query,title);
}

@override
String toString() {
    return 'PracticeRequest(mode: $mode, query: $query, title: $title)';
}


}

/// @nodoc
abstract mixin class _$PracticeRequestCopyWith<$Res> implements $PracticeRequestCopyWith<$Res> {
  factory _$PracticeRequestCopyWith(_PracticeRequest value, $Res Function(_PracticeRequest) _then) = __$PracticeRequestCopyWithImpl;
@override @useResult
$Res call({
 StudyMode mode, QuestionQuery query, String title
});


@override $QuestionQueryCopyWith<$Res> get query;

}
/// @nodoc
class __$PracticeRequestCopyWithImpl<$Res>
    implements _$PracticeRequestCopyWith<$Res> {
  __$PracticeRequestCopyWithImpl(this._self, this._then);

  final _PracticeRequest _self;
  final $Res Function(_PracticeRequest) _then;

/// Create a copy of PracticeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? query = null,Object? title = null,}) {
  return _then(_PracticeRequest(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as StudyMode,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as QuestionQuery,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of PracticeRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionQueryCopyWith<$Res> get query {
  
  return $QuestionQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}
}

// dart format on
