// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestRes _$LeaveRequestResFromJson(Map<String, dynamic> json) =>
    LeaveRequestRes(
      leaveTypeId: json['leaveTypeId'] as String,
      leaveTypeCode: json['leaveTypeCode'] as String,
      leaveTypeName: json['leaveTypeName'] as String,
      isPaid: json['isPaid'] as bool,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      startHalfDay: json['startHalfDay'] as bool,
      endHalfDay: json['endHalfDay'] as bool,
      days: (json['days'] as num).toDouble(),
      reason: json['reason'] as String,
      hasAttachment: json['hasAttachment'] as bool,
      attachmentName: json['attachmentName'] as String,
      status: json['status'] as String,
      reviewNote: json['reviewNote'] as String,
      cancelNote: json['cancelNote'] as String,
      breakdown:
          (json['breakdown'] as List<dynamic>?)
              ?.map((e) => LeaveDayItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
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

Map<String, dynamic> _$LeaveRequestResToJson(LeaveRequestRes instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'deletedBy': instance.deletedBy,
      'leaveTypeId': instance.leaveTypeId,
      'leaveTypeCode': instance.leaveTypeCode,
      'leaveTypeName': instance.leaveTypeName,
      'isPaid': instance.isPaid,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'startHalfDay': instance.startHalfDay,
      'endHalfDay': instance.endHalfDay,
      'days': instance.days,
      'reason': instance.reason,
      'hasAttachment': instance.hasAttachment,
      'attachmentName': instance.attachmentName,
      'status': instance.status,
      'reviewedAt': instance.reviewedAt?.toIso8601String(),
      'reviewNote': instance.reviewNote,
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'cancelNote': instance.cancelNote,
      'breakdown': instance.breakdown.map((e) => e.toJson()).toList(),
    };
