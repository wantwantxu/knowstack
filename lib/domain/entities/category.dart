import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'category.freezed.dart';
part 'category.g.dart';

@freezed
abstract class Category with _$Category {
  const factory Category({
    required String id,
    required String name,
    required Module module,
    String? parentId,
    @JsonKey(defaultValue: 0) required int order,
    String? icon,
  }) = _Category;

  factory Category.fromJson(Map<String, Object?> json) =>
      _$CategoryFromJson(json);
}
