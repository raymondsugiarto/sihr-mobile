// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_correction_create_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceCorrectionCreateReq _$AttendanceCorrectionCreateReqFromJson(
  Map<String, dynamic> json,
) => AttendanceCorrectionCreateReq(
  workDate: json['workDate'] as String,
  eventType: json['eventType'] as String,
  requestedAt: DateTime.parse(json['requestedAt'] as String),
  reason: json['reason'] as String,
);

Map<String, dynamic> _$AttendanceCorrectionCreateReqToJson(
  AttendanceCorrectionCreateReq instance,
) => <String, dynamic>{
  'workDate': instance.workDate,
  'eventType': instance.eventType,
  'requestedAt': _utc(instance.requestedAt),
  'reason': instance.reason,
};
