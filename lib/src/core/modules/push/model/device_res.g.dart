// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceRes _$DeviceResFromJson(Map<String, dynamic> json) => DeviceRes(
  platform: json['platform'] as String,
  appVersion: json['appVersion'] as String?,
  lastSeenAt: json['lastSeenAt'] == null
      ? null
      : DateTime.parse(json['lastSeenAt'] as String),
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

Map<String, dynamic> _$DeviceResToJson(DeviceRes instance) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt?.toIso8601String(),
  'createdBy': instance.createdBy,
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'updatedBy': instance.updatedBy,
  'deletedAt': instance.deletedAt?.toIso8601String(),
  'deletedBy': instance.deletedBy,
  'platform': instance.platform,
  'appVersion': instance.appVersion,
  'lastSeenAt': instance.lastSeenAt?.toIso8601String(),
};
