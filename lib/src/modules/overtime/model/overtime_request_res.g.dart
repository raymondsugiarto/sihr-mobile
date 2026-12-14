// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overtime_request_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OvertimeRequestRes _$OvertimeRequestResFromJson(Map<String, dynamic> json) =>
    OvertimeRequestRes(
      source: json['source'] as String,
      workDate: json['workDate'] as String,
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      crossesMidnight: json['crossesMidnight'] as bool,
      minutes: (json['minutes'] as num).toInt(),
      paidMinutes: (json['paidMinutes'] as num).toInt(),
      reason: json['reason'] as String,
      status: json['status'] as String,
      reviewNote: json['reviewNote'] as String,
      cancelNote: json['cancelNote'] as String,
      canCancel: json['canCancel'] as bool,
      verifiedMinutes: (json['verifiedMinutes'] as num?)?.toInt(),
      reviewedAt: json['reviewedAt'] == null
          ? null
          : DateTime.parse(json['reviewedAt'] as String),
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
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

Map<String, dynamic> _$OvertimeRequestResToJson(OvertimeRequestRes instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'deletedBy': instance.deletedBy,
      'source': instance.source,
      'workDate': instance.workDate,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'crossesMidnight': instance.crossesMidnight,
      'minutes': instance.minutes,
      'paidMinutes': instance.paidMinutes,
      'verifiedMinutes': instance.verifiedMinutes,
      'reason': instance.reason,
      'status': instance.status,
      'reviewedAt': instance.reviewedAt?.toIso8601String(),
      'reviewNote': instance.reviewNote,
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'cancelNote': instance.cancelNote,
      'canCancel': instance.canCancel,
    };
