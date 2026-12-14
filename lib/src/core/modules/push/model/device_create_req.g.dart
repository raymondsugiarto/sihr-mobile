// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_create_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceCreateReq _$DeviceCreateReqFromJson(Map<String, dynamic> json) =>
    DeviceCreateReq(
      token: json['token'] as String,
      platform: json['platform'] as String,
      appVersion: json['appVersion'] as String?,
    );

Map<String, dynamic> _$DeviceCreateReqToJson(DeviceCreateReq instance) =>
    <String, dynamic>{
      'token': instance.token,
      'platform': instance.platform,
      'appVersion': ?instance.appVersion,
    };
