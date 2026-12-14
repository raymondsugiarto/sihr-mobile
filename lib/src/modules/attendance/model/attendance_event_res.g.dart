// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_event_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceEventRes _$AttendanceEventResFromJson(
  Map<String, dynamic> json,
) => AttendanceEventRes(
  employeeId: json['employeeId'] as String,
  eventType: json['eventType'] as String,
  workDate: json['workDate'] as String,
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  isOffline: json['isOffline'] as bool,
  distanceMeters: (json['distanceMeters'] as num?)?.toDouble(),
  inRange: json['inRange'] as bool,
  workLocation: json['workLocation'] == null
      ? null
      : WorkLocationItem.fromJson(json['workLocation'] as Map<String, dynamic>),
  flags:
      (json['flags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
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

Map<String, dynamic> _$AttendanceEventResToJson(AttendanceEventRes instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'deletedBy': instance.deletedBy,
      'employeeId': instance.employeeId,
      'eventType': instance.eventType,
      'workDate': instance.workDate,
      'occurredAt': instance.occurredAt.toIso8601String(),
      'isOffline': instance.isOffline,
      'distanceMeters': instance.distanceMeters,
      'inRange': instance.inRange,
      'workLocation': instance.workLocation?.toJson(),
      'flags': instance.flags,
      'reason': instance.reason,
      'status': instance.status,
      'reviewNote': instance.reviewNote,
    };
