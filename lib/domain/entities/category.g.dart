// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Category _$CategoryFromJson(Map<String, dynamic> json) => _Category(
  id: json['id'] as String,
  name: json['name'] as String,
  module: $enumDecode(_$ModuleEnumMap, json['module']),
  parentId: json['parentId'] as String?,
  order: (json['order'] as num?)?.toInt() ?? 0,
  icon: json['icon'] as String?,
);

Map<String, dynamic> _$CategoryToJson(_Category instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'module': _$ModuleEnumMap[instance.module]!,
  'parentId': instance.parentId,
  'order': instance.order,
  'icon': instance.icon,
};

const _$ModuleEnumMap = {
  Module.tech: 'tech',
  Module.pm: 'pm',
  Module.pmp: 'pmp',
  Module.ruankao: 'ruankao',
};
