// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_calendar_day_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveCalendarDayItem _$LeaveCalendarDayItemFromJson(
  Map<String, dynamic> json,
) => LeaveCalendarDayItem(
  date: json['date'] as String,
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map(
            (e) => LeaveCalendarEntryItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
);

Map<String, dynamic> _$LeaveCalendarDayItemToJson(
  LeaveCalendarDayItem instance,
) => <String, dynamic>{
  'date': instance.date,
  'entries': instance.entries.map((e) => e.toJson()).toList(),
};
