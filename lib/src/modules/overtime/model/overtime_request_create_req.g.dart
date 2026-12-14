// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overtime_request_create_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OvertimeRequestCreateReq _$OvertimeRequestCreateReqFromJson(
  Map<String, dynamic> json,
) => OvertimeRequestCreateReq(
  source: json['source'] as String,
  workDate: json['workDate'] as String,
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String,
  reason: json['reason'] as String,
);

Map<String, dynamic> _$OvertimeRequestCreateReqToJson(
  OvertimeRequestCreateReq instance,
) => <String, dynamic>{
  'source': instance.source,
  'workDate': instance.workDate,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'reason': instance.reason,
};
