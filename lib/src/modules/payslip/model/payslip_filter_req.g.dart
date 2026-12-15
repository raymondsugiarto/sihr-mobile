// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payslip_filter_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayslipFilterReq _$PayslipFilterReqFromJson(Map<String, dynamic> json) =>
    PayslipFilterReq(
      year: (json['year'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PayslipFilterReqToJson(PayslipFilterReq instance) =>
    <String, dynamic>{
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'year': ?instance.year,
    };
