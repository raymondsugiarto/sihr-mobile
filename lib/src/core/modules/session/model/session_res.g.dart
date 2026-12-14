// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionRes _$SessionResFromJson(Map<String, dynamic> json) => SessionRes(
  accessToken: json['accessToken'] as String,
  refreshToken: json['refreshToken'] as String,
  expiresAt: DateTime.parse(json['expiresAt'] as String),
  user: UserItem.fromJson(json['user'] as Map<String, dynamic>),
  tenant: TenantItem.fromJson(json['tenant'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SessionResToJson(SessionRes instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'user': instance.user.toJson(),
      'tenant': instance.tenant.toJson(),
    };
