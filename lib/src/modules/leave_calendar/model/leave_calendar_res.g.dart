// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_calendar_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveCalendarRes _$LeaveCalendarResFromJson(Map<String, dynamic> json) =>
    LeaveCalendarRes(
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      days:
          (json['days'] as List<dynamic>?)
              ?.map(
                (e) => LeaveCalendarDayItem.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );

Map<String, dynamic> _$LeaveCalendarResToJson(LeaveCalendarRes instance) =>
    <String, dynamic>{
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'days': instance.days.map((e) => e.toJson()).toList(),
    };
