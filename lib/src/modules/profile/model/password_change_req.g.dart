// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_change_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordChangeReq _$PasswordChangeReqFromJson(Map<String, dynamic> json) =>
    PasswordChangeReq(
      currentPassword: json['currentPassword'] as String,
      newPassword: json['newPassword'] as String,
    );

Map<String, dynamic> _$PasswordChangeReqToJson(PasswordChangeReq instance) =>
    <String, dynamic>{
      'currentPassword': instance.currentPassword,
      'newPassword': instance.newPassword,
    };
