import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/overtime_rule/enum/overtime_rounding_mode.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';

void main() {
  group('OvertimeRuleRes', () {
    test('given [api json], when [fromJson], then reads the rules', () {
      final res = OvertimeRuleRes.fromJson({
        'minDurationMinutes': 30,
        'maxHoursPerDay': 4,
        'maxHoursPerMonth': 40,
        'roundingMinutes': 15,
        'roundingMode': 'nearest',
        'isDefault': true,
        'updatedAt': '2026-11-01T00:00:00Z',
      });

      expect(res.mode, OvertimeRoundingMode.nearest);
      expect(res.maxHoursPerMonth, 40);
      expect(res.isDefault, isTrue);
    });

    test('given [fake], when [toJson], then round-trips', () {
      final json = OvertimeRuleRes.fake().toJson();

      expect(OvertimeRuleRes.fromJson(json).toJson(), json);
    });

    test('given [json without isDefault], when [fromJson], then defaults', () {
      final res = OvertimeRuleRes.fromJson({
        'minDurationMinutes': 0,
        'maxHoursPerDay': 1,
        'maxHoursPerMonth': 1,
        'roundingMinutes': 0,
        'roundingMode': 'down',
      });

      expect(res.isDefault, isFalse);
      expect(res.updatedAt, isNull);
    });
  });
}
