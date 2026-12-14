// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consent_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsentRes _$ConsentResFromJson(Map<String, dynamic> json) => ConsentRes(
  kind: json['kind'] as String,
  policyVersion: json['policyVersion'] as String,
  acceptedAt: DateTime.parse(json['acceptedAt'] as String),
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

Map<String, dynamic> _$ConsentResToJson(ConsentRes instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'deletedBy': instance.deletedBy,
      'kind': instance.kind,
      'policyVersion': instance.policyVersion,
      'acceptedAt': instance.acceptedAt.toIso8601String(),
    };
