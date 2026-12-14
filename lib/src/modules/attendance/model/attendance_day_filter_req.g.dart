// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_day_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceDayFilterReq _$AttendanceDayFilterReqFromJson(
  Map<String, dynamic> json,
) => AttendanceDayFilterReq(
  startDate: json['startDate'] as String,
  endDate: json['endDate'] as String,
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$AttendanceDayFilterReqToJson(
  AttendanceDayFilterReq instance,
) => <String, dynamic>{
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
};
