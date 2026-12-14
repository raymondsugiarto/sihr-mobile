// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_correction_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceCorrectionFilterReq _$AttendanceCorrectionFilterReqFromJson(
  Map<String, dynamic> json,
) => AttendanceCorrectionFilterReq(
  status: json['status'] as String?,
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$AttendanceCorrectionFilterReqToJson(
  AttendanceCorrectionFilterReq instance,
) => <String, dynamic>{
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'status': ?instance.status,
};
