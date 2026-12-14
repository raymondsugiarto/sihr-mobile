// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roster_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RosterRes _$RosterResFromJson(Map<String, dynamic> json) => RosterRes(
  items: (json['items'] as List<dynamic>)
      .map((e) => RosterAssignmentRes.fromJson(e as Map<String, dynamic>))
      .toList(),
  pagination: PaginationMeta.fromJson(
    json['pagination'] as Map<String, dynamic>,
  ),
  holidays:
      (json['holidays'] as List<dynamic>?)
          ?.map((e) => HolidayItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  timezone: json['timezone'] as String,
);

Map<String, dynamic> _$RosterResToJson(RosterRes instance) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'pagination': instance.pagination.toJson(),
  'holidays': instance.holidays.map((e) => e.toJson()).toList(),
  'timezone': instance.timezone,
};
