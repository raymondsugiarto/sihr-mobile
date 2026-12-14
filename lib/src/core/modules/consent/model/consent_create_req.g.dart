// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consent_create_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsentCreateReq _$ConsentCreateReqFromJson(Map<String, dynamic> json) =>
    ConsentCreateReq(
      kind: json['kind'] as String,
      policyVersion: json['policyVersion'] as String,
    );

Map<String, dynamic> _$ConsentCreateReqToJson(ConsentCreateReq instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'policyVersion': instance.policyVersion,
    };
