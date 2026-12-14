// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_day_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveDayItem _$LeaveDayItemFromJson(Map<String, dynamic> json) => LeaveDayItem(
  date: json['date'] as String,
  units: (json['units'] as num).toDouble(),
);

Map<String, dynamic> _$LeaveDayItemToJson(LeaveDayItem instance) =>
    <String, dynamic>{'date': instance.date, 'units': instance.units};
