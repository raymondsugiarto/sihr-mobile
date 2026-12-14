// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_location_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkLocationItem _$WorkLocationItemFromJson(Map<String, dynamic> json) =>
    WorkLocationItem(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      radiusMeters: (json['radiusMeters'] as num).toInt(),
    );

Map<String, dynamic> _$WorkLocationItemToJson(WorkLocationItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'radiusMeters': instance.radiusMeters,
    };
