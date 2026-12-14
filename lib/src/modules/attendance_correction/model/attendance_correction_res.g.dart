// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_correction_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceCorrectionRes _$AttendanceCorrectionResFromJson(
  Map<String, dynamic> json,
) => AttendanceCorrectionRes(
  employeeId: json['employeeId'] as String,
  workDate: json['workDate'] as String,
  eventType: json['eventType'] as String,
  requestedAt: DateTime.parse(json['requestedAt'] as String),
  reason: json['reason'] as String,
  status: json['status'] as String,
  reviewNote: json['reviewNote'] as String,
  id: json['id'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  createdBy: json['createdBy'] as String?,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  updatedBy: json['updatedBy'] as String?,
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
  deletedBy: json['deletedBy'] as String?,
);

Map<String, dynamic> _$AttendanceCorrectionResToJson(
  AttendanceCorrectionRes instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt?.toIso8601String(),
  'createdBy': instance.createdBy,
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'updatedBy': instance.updatedBy,
  'deletedAt': instance.deletedAt?.toIso8601String(),
  'deletedBy': instance.deletedBy,
  'employeeId': instance.employeeId,
  'workDate': instance.workDate,
  'eventType': instance.eventType,
  'requestedAt': instance.requestedAt.toIso8601String(),
  'reason': instance.reason,
  'status': instance.status,
  'reviewNote': instance.reviewNote,
};
