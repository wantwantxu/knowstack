// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuestionQuery {

 Module? get module;/// 多选知识模块：命中任一模块即入选。
 Set<Module>? get modules; String? get categoryId; String? get subCategoryId;/// 多选板块：命中任一顶级分类即入选。
 Set<String>? get categoryIds;/// 多选子板块：命中任一二级分类即入选。
 Set<String>? get subCategoryIds;/// 难度等级筛选（1-5）。
 Set<int>? get difficulties; bool get includeSubcategories; Set<QuestionType>? get types; List<String>? get ids; String? get search; bool get onlyDue; bool get onlyFavorite; bool get onlyWrong; QuestionSort get sort; int? get limit; int? get offset;
/// Create a copy of QuestionQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionQueryCopyWith<QuestionQuery> get copyWith => _$QuestionQueryCopyWithImpl<QuestionQuery>(this as QuestionQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuestionQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionQuery&&(identical(other.module, _this.module) || other.module == _this.module)&&const DeepCollectionEquality().equals(other.modules, _this.modules)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.subCategoryId, _this.subCategoryId) || other.subCategoryId == _this.subCategoryId)&&const DeepCollectionEquality().equals(other.categoryIds, _this.categoryIds)&&const DeepCollectionEquality().equals(other.subCategoryIds, _this.subCategoryIds)&&const DeepCollectionEquality().equals(other.difficulties, _this.difficulties)&&(identical(other.includeSubcategories, _this.includeSubcategories) || other.includeSubcategories == _this.includeSubcategories)&&const DeepCollectionEquality().equals(other.types, _this.types)&&const DeepCollectionEquality().equals(other.ids, _this.ids)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.onlyDue, _this.onlyDue) || other.onlyDue == _this.onlyDue)&&(identical(other.onlyFavorite, _this.onlyFavorite) || other.onlyFavorite == _this.onlyFavorite)&&(identical(other.onlyWrong, _this.onlyWrong) || other.onlyWrong == _this.onlyWrong)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.offset, _this.offset) || other.offset == _this.offset));
}


@override
int get hashCode {
  final _this = this as QuestionQuery;
  return Object.hash(runtimeType,_this.module,const DeepCollectionEquality().hash(_this.modules),_this.categoryId,_this.subCategoryId,const DeepCollectionEquality().hash(_this.categoryIds),const DeepCollectionEquality().hash(_this.subCategoryIds),const DeepCollectionEquality().hash(_this.difficulties),_this.includeSubcategories,const DeepCollectionEquality().hash(_this.types),const DeepCollectionEquality().hash(_this.ids),_this.search,_this.onlyDue,_this.onlyFavorite,_this.onlyWrong,_this.sort,_this.limit,_this.offset);
}

@override
String toString() {
  final _this = this as QuestionQuery;
  return 'QuestionQuery(module: ${_this.module}, modules: ${_this.modules}, categoryId: ${_this.categoryId}, subCategoryId: ${_this.subCategoryId}, categoryIds: ${_this.categoryIds}, subCategoryIds: ${_this.subCategoryIds}, difficulties: ${_this.difficulties}, includeSubcategories: ${_this.includeSubcategories}, types: ${_this.types}, ids: ${_this.ids}, search: ${_this.search}, onlyDue: ${_this.onlyDue}, onlyFavorite: ${_this.onlyFavorite}, onlyWrong: ${_this.onlyWrong}, sort: ${_this.sort}, limit: ${_this.limit}, offset: ${_this.offset})';
}


}

/// @nodoc
abstract mixin class $QuestionQueryCopyWith<$Res>  {
  factory $QuestionQueryCopyWith(QuestionQuery value, $Res Function(QuestionQuery) _then) = _$QuestionQueryCopyWithImpl;
@useResult
$Res call({
 Module? module, Set<Module>? modules, String? categoryId, String? subCategoryId, Set<String>? categoryIds, Set<String>? subCategoryIds, Set<int>? difficulties, bool includeSubcategories, Set<QuestionType>? types, List<String>? ids, String? search, bool onlyDue, bool onlyFavorite, bool onlyWrong, QuestionSort sort, int? limit, int? offset
});




}
/// @nodoc
class _$QuestionQueryCopyWithImpl<$Res>
    implements $QuestionQueryCopyWith<$Res> {
  _$QuestionQueryCopyWithImpl(this._self, this._then);

  final QuestionQuery _self;
  final $Res Function(QuestionQuery) _then;

/// Create a copy of QuestionQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? module = freezed,Object? modules = freezed,Object? categoryId = freezed,Object? subCategoryId = freezed,Object? categoryIds = freezed,Object? subCategoryIds = freezed,Object? difficulties = freezed,Object? includeSubcategories = null,Object? types = freezed,Object? ids = freezed,Object? search = freezed,Object? onlyDue = null,Object? onlyFavorite = null,Object? onlyWrong = null,Object? sort = null,Object? limit = freezed,Object? offset = freezed,}) {
  return _then(QuestionQuery(
module: freezed == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as Module?,modules: freezed == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as Set<Module>?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,subCategoryId: freezed == subCategoryId ? _self.subCategoryId : subCategoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryIds: freezed == categoryIds ? _self.categoryIds : categoryIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,subCategoryIds: freezed == subCategoryIds ? _self.subCategoryIds : subCategoryIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,difficulties: freezed == difficulties ? _self.difficulties : difficulties // ignore: cast_nullable_to_non_nullable
as Set<int>?,includeSubcategories: null == includeSubcategories ? _self.includeSubcategories : includeSubcategories // ignore: cast_nullable_to_non_nullable
as bool,types: freezed == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as Set<QuestionType>?,ids: freezed == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,onlyDue: null == onlyDue ? _self.onlyDue : onlyDue // ignore: cast_nullable_to_non_nullable
as bool,onlyFavorite: null == onlyFavorite ? _self.onlyFavorite : onlyFavorite // ignore: cast_nullable_to_non_nullable
as bool,onlyWrong: null == onlyWrong ? _self.onlyWrong : onlyWrong // ignore: cast_nullable_to_non_nullable
as bool,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as QuestionSort,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionQuery].
extension QuestionQueryPatterns on QuestionQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionQuery value)  $default,){
final _that = this;
switch (_that) {
case _QuestionQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionQuery value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Module? module,  Set<Module>? modules,  String? categoryId,  String? subCategoryId,  Set<String>? categoryIds,  Set<String>? subCategoryIds,  Set<int>? difficulties,  bool includeSubcategories,  Set<QuestionType>? types,  List<String>? ids,  String? search,  bool onlyDue,  bool onlyFavorite,  bool onlyWrong,  QuestionSort sort,  int? limit,  int? offset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionQuery() when $default != null:
return $default(_that.module,_that.modules,_that.categoryId,_that.subCategoryId,_that.categoryIds,_that.subCategoryIds,_that.difficulties,_that.includeSubcategories,_that.types,_that.ids,_that.search,_that.onlyDue,_that.onlyFavorite,_that.onlyWrong,_that.sort,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Module? module,  Set<Module>? modules,  String? categoryId,  String? subCategoryId,  Set<String>? categoryIds,  Set<String>? subCategoryIds,  Set<int>? difficulties,  bool includeSubcategories,  Set<QuestionType>? types,  List<String>? ids,  String? search,  bool onlyDue,  bool onlyFavorite,  bool onlyWrong,  QuestionSort sort,  int? limit,  int? offset)  $default,) {final _that = this;
switch (_that) {
case _QuestionQuery():
return $default(_that.module,_that.modules,_that.categoryId,_that.subCategoryId,_that.categoryIds,_that.subCategoryIds,_that.difficulties,_that.includeSubcategories,_that.types,_that.ids,_that.search,_that.onlyDue,_that.onlyFavorite,_that.onlyWrong,_that.sort,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Module? module,  Set<Module>? modules,  String? categoryId,  String? subCategoryId,  Set<String>? categoryIds,  Set<String>? subCategoryIds,  Set<int>? difficulties,  bool includeSubcategories,  Set<QuestionType>? types,  List<String>? ids,  String? search,  bool onlyDue,  bool onlyFavorite,  bool onlyWrong,  QuestionSort sort,  int? limit,  int? offset)?  $default,) {final _that = this;
switch (_that) {
case _QuestionQuery() when $default != null:
return $default(_that.module,_that.modules,_that.categoryId,_that.subCategoryId,_that.categoryIds,_that.subCategoryIds,_that.difficulties,_that.includeSubcategories,_that.types,_that.ids,_that.search,_that.onlyDue,_that.onlyFavorite,_that.onlyWrong,_that.sort,_that.limit,_that.offset);case _:
  return null;

}
}

}

/// @nodoc


class _QuestionQuery implements QuestionQuery {
  const _QuestionQuery({this.module,  Set<Module>? modules, this.categoryId, this.subCategoryId,  Set<String>? categoryIds,  Set<String>? subCategoryIds,  Set<int>? difficulties, this.includeSubcategories = true,  Set<QuestionType>? types,  List<String>? ids, this.search, this.onlyDue = false, this.onlyFavorite = false, this.onlyWrong = false, this.sort = QuestionSort.defaultOrder, this.limit, this.offset}): _modules = modules,_categoryIds = categoryIds,_subCategoryIds = subCategoryIds,_difficulties = difficulties,_types = types,_ids = ids;
  

@override final  Module? module;
/// 多选知识模块：命中任一模块即入选。
 final  Set<Module>? _modules;
/// 多选知识模块：命中任一模块即入选。
@override Set<Module>? get modules {
  final value = _modules;
  if (value == null) return null;
  if (_modules is EqualUnmodifiableSetView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

@override final  String? categoryId;
@override final  String? subCategoryId;
/// 多选板块：命中任一顶级分类即入选。
 final  Set<String>? _categoryIds;
/// 多选板块：命中任一顶级分类即入选。
@override Set<String>? get categoryIds {
  final value = _categoryIds;
  if (value == null) return null;
  if (_categoryIds is EqualUnmodifiableSetView) return _categoryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

/// 多选子板块：命中任一二级分类即入选。
 final  Set<String>? _subCategoryIds;
/// 多选子板块：命中任一二级分类即入选。
@override Set<String>? get subCategoryIds {
  final value = _subCategoryIds;
  if (value == null) return null;
  if (_subCategoryIds is EqualUnmodifiableSetView) return _subCategoryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

/// 难度等级筛选（1-5）。
 final  Set<int>? _difficulties;
/// 难度等级筛选（1-5）。
@override Set<int>? get difficulties {
  final value = _difficulties;
  if (value == null) return null;
  if (_difficulties is EqualUnmodifiableSetView) return _difficulties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

@override@JsonKey() final  bool includeSubcategories;
 final  Set<QuestionType>? _types;
@override Set<QuestionType>? get types {
  final value = _types;
  if (value == null) return null;
  if (_types is EqualUnmodifiableSetView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

 final  List<String>? _ids;
@override List<String>? get ids {
  final value = _ids;
  if (value == null) return null;
  if (_ids is EqualUnmodifiableListView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? search;
@override@JsonKey() final  bool onlyDue;
@override@JsonKey() final  bool onlyFavorite;
@override@JsonKey() final  bool onlyWrong;
@override@JsonKey() final  QuestionSort sort;
@override final  int? limit;
@override final  int? offset;

/// Create a copy of QuestionQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionQueryCopyWith<_QuestionQuery> get copyWith => __$QuestionQueryCopyWithImpl<_QuestionQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionQuery&&(identical(other.module, module) || other.module == module)&&const DeepCollectionEquality().equals(other.modules, _modules)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.subCategoryId, subCategoryId) || other.subCategoryId == subCategoryId)&&const DeepCollectionEquality().equals(other.categoryIds, _categoryIds)&&const DeepCollectionEquality().equals(other.subCategoryIds, _subCategoryIds)&&const DeepCollectionEquality().equals(other.difficulties, _difficulties)&&(identical(other.includeSubcategories, includeSubcategories) || other.includeSubcategories == includeSubcategories)&&const DeepCollectionEquality().equals(other.types, _types)&&const DeepCollectionEquality().equals(other.ids, _ids)&&(identical(other.search, search) || other.search == search)&&(identical(other.onlyDue, onlyDue) || other.onlyDue == onlyDue)&&(identical(other.onlyFavorite, onlyFavorite) || other.onlyFavorite == onlyFavorite)&&(identical(other.onlyWrong, onlyWrong) || other.onlyWrong == onlyWrong)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset));
}


@override
int get hashCode {
    return Object.hash(runtimeType,module,const DeepCollectionEquality().hash(_modules),categoryId,subCategoryId,const DeepCollectionEquality().hash(_categoryIds),const DeepCollectionEquality().hash(_subCategoryIds),const DeepCollectionEquality().hash(_difficulties),includeSubcategories,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_ids),search,onlyDue,onlyFavorite,onlyWrong,sort,limit,offset);
}

@override
String toString() {
    return 'QuestionQuery(module: $module, modules: $modules, categoryId: $categoryId, subCategoryId: $subCategoryId, categoryIds: $categoryIds, subCategoryIds: $subCategoryIds, difficulties: $difficulties, includeSubcategories: $includeSubcategories, types: $types, ids: $ids, search: $search, onlyDue: $onlyDue, onlyFavorite: $onlyFavorite, onlyWrong: $onlyWrong, sort: $sort, limit: $limit, offset: $offset)';
}


}

/// @nodoc
abstract mixin class _$QuestionQueryCopyWith<$Res> implements $QuestionQueryCopyWith<$Res> {
  factory _$QuestionQueryCopyWith(_QuestionQuery value, $Res Function(_QuestionQuery) _then) = __$QuestionQueryCopyWithImpl;
@override @useResult
$Res call({
 Module? module, Set<Module>? modules, String? categoryId, String? subCategoryId, Set<String>? categoryIds, Set<String>? subCategoryIds, Set<int>? difficulties, bool includeSubcategories, Set<QuestionType>? types, List<String>? ids, String? search, bool onlyDue, bool onlyFavorite, bool onlyWrong, QuestionSort sort, int? limit, int? offset
});




}
/// @nodoc
class __$QuestionQueryCopyWithImpl<$Res>
    implements _$QuestionQueryCopyWith<$Res> {
  __$QuestionQueryCopyWithImpl(this._self, this._then);

  final _QuestionQuery _self;
  final $Res Function(_QuestionQuery) _then;

/// Create a copy of QuestionQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? module = freezed,Object? modules = freezed,Object? categoryId = freezed,Object? subCategoryId = freezed,Object? categoryIds = freezed,Object? subCategoryIds = freezed,Object? difficulties = freezed,Object? includeSubcategories = null,Object? types = freezed,Object? ids = freezed,Object? search = freezed,Object? onlyDue = null,Object? onlyFavorite = null,Object? onlyWrong = null,Object? sort = null,Object? limit = freezed,Object? offset = freezed,}) {
  return _then(_QuestionQuery(
module: freezed == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as Module?,modules: freezed == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as Set<Module>?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,subCategoryId: freezed == subCategoryId ? _self.subCategoryId : subCategoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryIds: freezed == categoryIds ? _self._categoryIds : categoryIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,subCategoryIds: freezed == subCategoryIds ? _self._subCategoryIds : subCategoryIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,difficulties: freezed == difficulties ? _self._difficulties : difficulties // ignore: cast_nullable_to_non_nullable
as Set<int>?,includeSubcategories: null == includeSubcategories ? _self.includeSubcategories : includeSubcategories // ignore: cast_nullable_to_non_nullable
as bool,types: freezed == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as Set<QuestionType>?,ids: freezed == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,onlyDue: null == onlyDue ? _self.onlyDue : onlyDue // ignore: cast_nullable_to_non_nullable
as bool,onlyFavorite: null == onlyFavorite ? _self.onlyFavorite : onlyFavorite // ignore: cast_nullable_to_non_nullable
as bool,onlyWrong: null == onlyWrong ? _self.onlyWrong : onlyWrong // ignore: cast_nullable_to_non_nullable
as bool,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as QuestionSort,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
