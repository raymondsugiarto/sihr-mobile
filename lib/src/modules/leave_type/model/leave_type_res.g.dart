// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_type_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveTypeRes _$LeaveTypeResFromJson(Map<String, dynamic> json) => LeaveTypeRes(
  code: json['code'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  isPaid: json['isPaid'] as bool,
  defaultAnnualQuota: (json['defaultAnnualQuota'] as num).toDouble(),
  tracksBalance: json['tracksBalance'] as bool,
  requiresAttachment: json['requiresAttachment'] as bool,
  allowHalfDay: json['allowHalfDay'] as bool,
  isActive: json['isActive'] as bool,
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

Map<String, dynamic> _$LeaveTypeResToJson(LeaveTypeRes instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'deletedBy': instance.deletedBy,
      'code': instance.code,
      'name': instance.name,
      'description': instance.description,
      'isPaid': instance.isPaid,
      'defaultAnnualQuota': instance.defaultAnnualQuota,
      'tracksBalance': instance.tracksBalance,
      'requiresAttachment': instance.requiresAttachment,
      'allowHalfDay': instance.allowHalfDay,
      'isActive': instance.isActive,
    };
