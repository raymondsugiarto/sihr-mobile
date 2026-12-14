// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_create_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestCreateReq _$LeaveRequestCreateReqFromJson(
  Map<String, dynamic> json,
) => LeaveRequestCreateReq(
  leaveTypeId: json['leaveTypeId'] as String,
  startDate: json['startDate'] as String,
  endDate: json['endDate'] as String,
  startHalfDay: json['startHalfDay'] as bool,
  endHalfDay: json['endHalfDay'] as bool,
  reason: json['reason'] as String,
);

Map<String, dynamic> _$LeaveRequestCreateReqToJson(
  LeaveRequestCreateReq instance,
) => <String, dynamic>{
  'leaveTypeId': instance.leaveTypeId,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'startHalfDay': instance.startHalfDay,
  'endHalfDay': instance.endHalfDay,
  'reason': instance.reason,
};
