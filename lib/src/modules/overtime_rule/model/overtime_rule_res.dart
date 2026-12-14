import 'package:hr_mobile/src/modules/overtime_rule/enum/overtime_rounding_mode.dart';
import 'package:json_annotation/json_annotation.dart';

part 'overtime_rule_res.g.dart';

/// `GET /overtime-rules`: the company overtime rules (PRD FR-6.3).
/// `roundingMinutes` 0 means no rounding.
@JsonSerializable()
class OvertimeRuleRes {
  int minDurationMinutes;
  int maxHoursPerDay;
  int maxHoursPerMonth;
  int roundingMinutes;
  String roundingMode;
  bool isDefault;
  DateTime? updatedAt;

  OvertimeRuleRes({
    required this.minDurationMinutes,
    required this.maxHoursPerDay,
    required this.maxHoursPerMonth,
    required this.roundingMinutes,
    required this.roundingMode,
    this.isDefault = false,
    this.updatedAt,
  });

  OvertimeRoundingMode? get mode =>
      OvertimeRoundingMode.fromValue(roundingMode);

  factory OvertimeRuleRes.fromJson(Map<String, dynamic> json) =>
      _$OvertimeRuleResFromJson(json);

  Map<String, dynamic> toJson() => _$OvertimeRuleResToJson(this);

  factory OvertimeRuleRes.fake() => OvertimeRuleRes(
    minDurationMinutes: 30,
    maxHoursPerDay: 4,
    maxHoursPerMonth: 40,
    roundingMinutes: 15,
    roundingMode: OvertimeRoundingMode.down.value,
    isDefault: true,
    updatedAt: DateTime.utc(2026, 11, 1),
  );
}
