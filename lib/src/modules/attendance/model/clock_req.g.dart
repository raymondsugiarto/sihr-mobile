// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClockReq _$ClockReqFromJson(Map<String, dynamic> json) => ClockReq(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  accuracyMeters: (json['accuracyMeters'] as num).toDouble(),
  deviceId: json['deviceId'] as String?,
  isMockLocation: json['isMockLocation'] as bool,
  reason: json['reason'] as String?,
  source: json['source'] as String? ?? 'mobile',
);

Map<String, dynamic> _$ClockReqToJson(ClockReq instance) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'accuracyMeters': instance.accuracyMeters,
  'deviceId': ?instance.deviceId,
  'isMockLocation': instance.isMockLocation,
  'reason': ?instance.reason,
  'source': instance.source,
};
