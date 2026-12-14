// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestFilterReq _$LeaveRequestFilterReqFromJson(
  Map<String, dynamic> json,
) => LeaveRequestFilterReq(
  status: json['status'] as String?,
  startDate: json['startDate'] as String?,
  endDate: json['endDate'] as String?,
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$LeaveRequestFilterReqToJson(
  LeaveRequestFilterReq instance,
) => <String, dynamic>{
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'status': ?instance.status,
  'startDate': ?instance.startDate,
  'endDate': ?instance.endDate,
};
