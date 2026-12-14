import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/overtime_rule/enum/overtime_rounding_mode.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:hr_mobile/src/modules/overtime_rule/widget/overtime_rules_hint.dart';

void main() {
  Future<void> pump(WidgetTester tester, OvertimeRuleRes rule) =>
      tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: OvertimeRulesHint(rule: rule)),
        ),
      );

  group('OvertimeRulesHint', () {
    testWidgets('given [rounding down], when [shown], then says rounded down', (
      tester,
    ) async {
      await pump(tester, OvertimeRuleRes.fake());

      expect(find.text('overtime.rules.rounding_down'), findsOneWidget);
    });

    testWidgets('given [rounding nearest], when [shown], then says nearest', (
      tester,
    ) async {
      await pump(
        tester,
        OvertimeRuleRes.fake()
          ..roundingMode = OvertimeRoundingMode.nearest.value,
      );

      expect(find.text('overtime.rules.rounding_nearest'), findsOneWidget);
    });

    testWidgets('given [no rounding], when [shown], then says not rounded', (
      tester,
    ) async {
      await pump(tester, OvertimeRuleRes.fake()..roundingMinutes = 0);

      expect(find.text('overtime.rules.rounding_none'), findsOneWidget);
    });
  });
}
