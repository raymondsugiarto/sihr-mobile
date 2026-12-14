// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_balance_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveBalanceRes _$LeaveBalanceResFromJson(Map<String, dynamic> json) =>
    LeaveBalanceRes(
      leaveTypeId: json['leaveTypeId'] as String,
      leaveTypeCode: json['leaveTypeCode'] as String,
      leaveTypeName: json['leaveTypeName'] as String,
      year: (json['year'] as num).toInt(),
      entitlement: (json['entitlement'] as num).toDouble(),
      used: (json['used'] as num).toDouble(),
      pending: (json['pending'] as num).toDouble(),
      remaining: (json['remaining'] as num).toDouble(),
      note: json['note'] as String,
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

Map<String, dynamic> _$LeaveBalanceResToJson(LeaveBalanceRes instance) =>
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
      'year': instance.year,
      'entitlement': instance.entitlement,
      'used': instance.used,
      'pending': instance.pending,
      'remaining': instance.remaining,
      'note': instance.note,
    };
