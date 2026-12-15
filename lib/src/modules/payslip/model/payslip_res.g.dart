// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payslip_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayslipRes _$PayslipResFromJson(Map<String, dynamic> json) => PayslipRes(
  id: json['id'] as String,
  period: json['period'] as String,
  gross: (json['gross'] as num).toInt(),
  totalDeductions: (json['totalDeductions'] as num).toInt(),
  net: (json['net'] as num).toInt(),
  runStatus: json['runStatus'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  createdBy: json['createdBy'] as String?,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  updatedBy: json['updatedBy'] as String?,
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
  deletedBy: json['deletedBy'] as String?,
);

Map<String, dynamic> _$PayslipResToJson(PayslipRes instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'deletedBy': instance.deletedBy,
      'period': instance.period,
      'gross': instance.gross,
      'totalDeductions': instance.totalDeductions,
      'net': instance.net,
      'runStatus': instance.runStatus,
    };
