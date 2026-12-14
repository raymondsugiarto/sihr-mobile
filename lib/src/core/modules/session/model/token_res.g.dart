// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenRes _$TokenResFromJson(Map<String, dynamic> json) => TokenRes(
  accessToken: json['accessToken'] as String,
  refreshToken: json['refreshToken'] as String,
  expiresAt: DateTime.parse(json['expiresAt'] as String),
);

Map<String, dynamic> _$TokenResToJson(TokenRes instance) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
  'expiresAt': instance.expiresAt.toIso8601String(),
};
