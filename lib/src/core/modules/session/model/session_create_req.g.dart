// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_create_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionCreateReq _$SessionCreateReqFromJson(Map<String, dynamic> json) =>
    SessionCreateReq(
      companyCode: json['companyCode'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      deviceId: json['deviceId'] as String?,
    );

Map<String, dynamic> _$SessionCreateReqToJson(SessionCreateReq instance) =>
    <String, dynamic>{
      'companyCode': instance.companyCode,
      'email': instance.email,
      'password': instance.password,
      'deviceId': ?instance.deviceId,
    };
