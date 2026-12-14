// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShiftItem _$ShiftItemFromJson(Map<String, dynamic> json) => ShiftItem(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String,
  breakMinutes: (json['breakMinutes'] as num).toInt(),
  color: json['color'] as String,
  crossesMidnight: json['crossesMidnight'] as bool,
);

Map<String, dynamic> _$ShiftItemToJson(ShiftItem instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'breakMinutes': instance.breakMinutes,
  'color': instance.color,
  'crossesMidnight': instance.crossesMidnight,
};
