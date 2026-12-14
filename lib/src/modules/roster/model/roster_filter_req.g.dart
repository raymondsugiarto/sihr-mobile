// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roster_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RosterFilterReq _$RosterFilterReqFromJson(Map<String, dynamic> json) =>
    RosterFilterReq(
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
    );

Map<String, dynamic> _$RosterFilterReqToJson(RosterFilterReq instance) =>
    <String, dynamic>{
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
    };
