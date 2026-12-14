import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_status_chip.dart';
import 'package:hr_mobile/src/core/style/app_semantic_colors.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';

void main() {
  group('AppStatusChip', () {
    Future<void> pumpChip(
      WidgetTester tester, {
      required AppStatusTone tone,
      required ThemeData theme,
    }) => tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: AppStatusChip(label: tone.name, tone: tone),
        ),
      ),
    );

    void expectToneColors(
      WidgetTester tester, {
      required Color bg,
      required Color fg,
      required String label,
    }) {
      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration! as BoxDecoration;
      final text = tester.widget<Text>(find.text(label));
      expect(decoration.color, bg);
      expect(text.style?.color, fg);
    }

    testWidgets(
      'given [light theme], when [rendered per tone], then uses light semantic colors',
      (tester) async {
        final cases = {
          AppStatusTone.success: (
            AppSemanticColors.light.successBg,
            AppSemanticColors.light.successFg,
          ),
          AppStatusTone.warning: (
            AppSemanticColors.light.warningBg,
            AppSemanticColors.light.warningFg,
          ),
          AppStatusTone.danger: (
            AppSemanticColors.light.dangerBg,
            AppSemanticColors.light.dangerFg,
          ),
          AppStatusTone.info: (
            AppSemanticColors.light.infoBg,
            AppSemanticColors.light.infoFg,
          ),
          AppStatusTone.neutral: (
            AppSemanticColors.light.neutralBg,
            AppSemanticColors.light.neutralFg,
          ),
        };

        for (final entry in cases.entries) {
          await pumpChip(tester, tone: entry.key, theme: AppTheme.light());
          expectToneColors(
            tester,
            bg: entry.value.$1,
            fg: entry.value.$2,
            label: entry.key.name,
          );
        }
      },
    );

    testWidgets(
      'given [dark theme], when [rendered per tone], then uses dark semantic colors',
      (tester) async {
        final cases = {
          AppStatusTone.success: (
            AppSemanticColors.dark.successBg,
            AppSemanticColors.dark.successFg,
          ),
          AppStatusTone.warning: (
            AppSemanticColors.dark.warningBg,
            AppSemanticColors.dark.warningFg,
          ),
          AppStatusTone.danger: (
            AppSemanticColors.dark.dangerBg,
            AppSemanticColors.dark.dangerFg,
          ),
          AppStatusTone.info: (
            AppSemanticColors.dark.infoBg,
            AppSemanticColors.dark.infoFg,
          ),
          AppStatusTone.neutral: (
            AppSemanticColors.dark.neutralBg,
            AppSemanticColors.dark.neutralFg,
          ),
        };

        for (final entry in cases.entries) {
          await pumpChip(tester, tone: entry.key, theme: AppTheme.dark());
          expectToneColors(
            tester,
            bg: entry.value.$1,
            fg: entry.value.$2,
            label: entry.key.name,
          );
        }
      },
    );

    testWidgets(
      'given [theme without AppSemanticColors], when [rendered], then falls back to light palette',
      (tester) async {
        await pumpChip(
          tester,
          tone: AppStatusTone.success,
          theme: ThemeData.light(),
        );

        expectToneColors(
          tester,
          bg: AppSemanticColors.light.successBg,
          fg: AppSemanticColors.light.successFg,
          label: AppStatusTone.success.name,
        );
      },
    );
  });
}
