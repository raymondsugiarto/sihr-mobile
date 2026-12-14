// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consent_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsentFilterReq _$ConsentFilterReqFromJson(Map<String, dynamic> json) =>
    ConsentFilterReq(
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ConsentFilterReqToJson(ConsentFilterReq instance) =>
    <String, dynamic>{'page': ?instance.page, 'pageSize': ?instance.pageSize};
