// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_type_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveTypeFilterReq _$LeaveTypeFilterReqFromJson(Map<String, dynamic> json) =>
    LeaveTypeFilterReq(
      activeOnly: json['activeOnly'] as bool?,
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LeaveTypeFilterReqToJson(LeaveTypeFilterReq instance) =>
    <String, dynamic>{
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'activeOnly': ?instance.activeOnly,
    };
