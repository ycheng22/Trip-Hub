// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checklist_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChecklistItem _$ChecklistItemFromJson(Map<String, dynamic> json) =>
    _ChecklistItem(
      id: json['id'] as String,
      text: json['text'] as String,
      color: $enumDecodeNullable(_$ChecklistColorEnumMap, json['color']),
      done: json['done'] as bool? ?? false,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$ChecklistItemToJson(_ChecklistItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'color': _$ChecklistColorEnumMap[instance.color],
      'done': instance.done,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$ChecklistColorEnumMap = {
  ChecklistColor.red: 'red',
  ChecklistColor.amber: 'amber',
  ChecklistColor.blue: 'blue',
};
