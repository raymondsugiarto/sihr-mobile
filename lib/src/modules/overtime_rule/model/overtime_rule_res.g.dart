// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overtime_rule_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OvertimeRuleRes _$OvertimeRuleResFromJson(Map<String, dynamic> json) =>
    OvertimeRuleRes(
      minDurationMinutes: (json['minDurationMinutes'] as num).toInt(),
      maxHoursPerDay: (json['maxHoursPerDay'] as num).toInt(),
      maxHoursPerMonth: (json['maxHoursPerMonth'] as num).toInt(),
      roundingMinutes: (json['roundingMinutes'] as num).toInt(),
      roundingMode: json['roundingMode'] as String,
      isDefault: json['isDefault'] as bool? ?? false,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$OvertimeRuleResToJson(OvertimeRuleRes instance) =>
    <String, dynamic>{
      'minDurationMinutes': instance.minDurationMinutes,
      'maxHoursPerDay': instance.maxHoursPerDay,
      'maxHoursPerMonth': instance.maxHoursPerMonth,
      'roundingMinutes': instance.roundingMinutes,
      'roundingMode': instance.roundingMode,
      'isDefault': instance.isDefault,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
