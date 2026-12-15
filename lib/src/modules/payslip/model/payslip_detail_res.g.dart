// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payslip_detail_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayslipDetailRes _$PayslipDetailResFromJson(Map<String, dynamic> json) =>
    PayslipDetailRes(
        id: json['id'] as String,
        period: json['period'] as String,
        gross: (json['gross'] as num).toInt(),
        totalDeductions: (json['totalDeductions'] as num).toInt(),
        net: (json['net'] as num).toInt(),
        runStatus: json['runStatus'] as String?,
        companyName: json['companyName'] as String?,
        employeeNumber: json['employeeNumber'] as String?,
        employeeName: json['employeeName'] as String?,
        baseSalary: (json['baseSalary'] as num?)?.toInt() ?? 0,
        basePay: (json['basePay'] as num?)?.toInt() ?? 0,
        overtimePay: (json['overtimePay'] as num?)?.toInt() ?? 0,
        employedDays: (json['employedDays'] as num?)?.toInt() ?? 0,
        periodDays: (json['periodDays'] as num?)?.toInt() ?? 0,
        workingDayBasis: (json['workingDayBasis'] as num?)?.toInt() ?? 0,
        overtimeMinutes: (json['overtimeMinutes'] as num?)?.toInt() ?? 0,
        unpaidLeaveDays: json['unpaidLeaveDays'] as num? ?? 0,
        absentDays: (json['absentDays'] as num?)?.toInt() ?? 0,
        lines:
            (json['lines'] as List<dynamic>?)
                ?.map(
                  (e) => PayslipLineItem.fromJson(e as Map<String, dynamic>),
                )
                .toList() ??
            const [],
      )
      ..createdAt = json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String)
      ..createdBy = json['createdBy'] as String?
      ..updatedAt = json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String)
      ..updatedBy = json['updatedBy'] as String?
      ..deletedAt = json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String)
      ..deletedBy = json['deletedBy'] as String?;

Map<String, dynamic> _$PayslipDetailResToJson(PayslipDetailRes instance) =>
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
      'companyName': instance.companyName,
      'employeeNumber': instance.employeeNumber,
      'employeeName': instance.employeeName,
      'baseSalary': instance.baseSalary,
      'basePay': instance.basePay,
      'overtimePay': instance.overtimePay,
      'employedDays': instance.employedDays,
      'periodDays': instance.periodDays,
      'workingDayBasis': instance.workingDayBasis,
      'overtimeMinutes': instance.overtimeMinutes,
      'unpaidLeaveDays': instance.unpaidLeaveDays,
      'absentDays': instance.absentDays,
      'lines': instance.lines.map((e) => e.toJson()).toList(),
    };
