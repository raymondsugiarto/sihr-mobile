// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_day_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceDayRes _$AttendanceDayResFromJson(
  Map<String, dynamic> json,
) => AttendanceDayRes(
  date: json['date'] as String,
  status: json['status'] as String,
  shiftName: json['shiftName'] as String?,
  scheduledStart: json['scheduledStart'] == null
      ? null
      : DateTime.parse(json['scheduledStart'] as String),
  scheduledEnd: json['scheduledEnd'] == null
      ? null
      : DateTime.parse(json['scheduledEnd'] as String),
  clockIn: json['clockIn'] == null
      ? null
      : AttendanceEventRes.fromJson(json['clockIn'] as Map<String, dynamic>),
  clockOut: json['clockOut'] == null
      ? null
      : AttendanceEventRes.fromJson(json['clockOut'] as Map<String, dynamic>),
  isLate: json['isLate'] as bool,
  lateMinutes: (json['lateMinutes'] as num).toInt(),
  isEarlyLeave: json['isEarlyLeave'] as bool,
  earlyLeaveMinutes: (json['earlyLeaveMinutes'] as num).toInt(),
  isAbsent: json['isAbsent'] as bool,
  missingClockOut: json['missingClockOut'] as bool,
  workedMinutes: (json['workedMinutes'] as num).toInt(),
  pendingCount: (json['pendingCount'] as num).toInt(),
  holidayName: json['holidayName'] as String?,
);

Map<String, dynamic> _$AttendanceDayResToJson(AttendanceDayRes instance) =>
    <String, dynamic>{
      'date': instance.date,
      'status': instance.status,
      'shiftName': instance.shiftName,
      'scheduledStart': instance.scheduledStart?.toIso8601String(),
      'scheduledEnd': instance.scheduledEnd?.toIso8601String(),
      'clockIn': instance.clockIn?.toJson(),
      'clockOut': instance.clockOut?.toJson(),
      'isLate': instance.isLate,
      'lateMinutes': instance.lateMinutes,
      'isEarlyLeave': instance.isEarlyLeave,
      'earlyLeaveMinutes': instance.earlyLeaveMinutes,
      'isAbsent': instance.isAbsent,
      'missingClockOut': instance.missingClockOut,
      'workedMinutes': instance.workedMinutes,
      'pendingCount': instance.pendingCount,
      'holidayName': instance.holidayName,
    };
