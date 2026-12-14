// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overtime_request_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OvertimeRequestFilterReq _$OvertimeRequestFilterReqFromJson(
  Map<String, dynamic> json,
) => OvertimeRequestFilterReq(
  status: json['status'] as String?,
  source: json['source'] as String?,
  startDate: json['startDate'] as String?,
  endDate: json['endDate'] as String?,
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$OvertimeRequestFilterReqToJson(
  OvertimeRequestFilterReq instance,
) => <String, dynamic>{
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'status': ?instance.status,
  'source': ?instance.source,
  'startDate': ?instance.startDate,
  'endDate': ?instance.endDate,
};
