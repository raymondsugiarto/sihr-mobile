// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overtime_summary_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OvertimeSummaryRes _$OvertimeSummaryResFromJson(Map<String, dynamic> json) =>
    OvertimeSummaryRes(
      month: json['month'] as String,
      requestCount: (json['requestCount'] as num).toInt(),
      computedMinutes: (json['computedMinutes'] as num).toInt(),
      paidMinutes: (json['paidMinutes'] as num).toInt(),
      paidHours: (json['paidHours'] as num).toDouble(),
    );

Map<String, dynamic> _$OvertimeSummaryResToJson(OvertimeSummaryRes instance) =>
    <String, dynamic>{
      'month': instance.month,
      'requestCount': instance.requestCount,
      'computedMinutes': instance.computedMinutes,
      'paidMinutes': instance.paidMinutes,
      'paidHours': instance.paidHours,
    };
