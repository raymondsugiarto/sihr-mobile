import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/style/app_semantic_colors.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';

void main() {
  group('AppTheme', () {
    test(
      'given [light theme], when [built], then matches color guidelines',
      () {
        final theme = AppTheme.light();
        final scheme = theme.colorScheme;
        final semantic = theme.extension<AppSemanticColors>();

        expect(scheme.primary, const Color(0xFF2563EB));
        expect(scheme.onPrimary, const Color(0xFFFFFFFF));
        expect(scheme.primaryContainer, const Color(0xFFDBEAFE));
        expect(scheme.onPrimaryContainer, const Color(0xFF1E3A8A));
        expect(scheme.secondary, const Color(0xFF4F46E5));
        expect(scheme.tertiary, const Color(0xFF0891B2));
        expect(scheme.surface, const Color(0xFFF8FAFC));
        expect(scheme.surfaceContainerLow, const Color(0xFFFFFFFF));
        expect(scheme.surfaceContainerHigh, const Color(0xFFF1F5F9));
        expect(scheme.onSurface, const Color(0xFF0F172A));
        expect(scheme.onSurfaceVariant, const Color(0xFF64748B));
        expect(scheme.outlineVariant, const Color(0xFFE2E8F0));
        expect(scheme.error, const Color(0xFFDC2626));
        expect(scheme.errorContainer, const Color(0xFFFEE2E2));
        expect(scheme.scrim, const Color(0xFF050B18));

        expect(semantic, AppSemanticColors.light);
        expect(
          theme.navigationBarTheme.backgroundColor,
          scheme.surfaceContainerLow,
        );
        expect(
          theme.navigationBarTheme.indicatorColor,
          scheme.primaryContainer,
        );
        expect(
          theme.navigationBarTheme.iconTheme?.resolve({
            WidgetState.selected,
          })?.color,
          scheme.primary,
        );
        expect(
          theme.navigationBarTheme.iconTheme?.resolve({})?.color,
          scheme.onSurfaceVariant,
        );
        expect(
          theme.navigationBarTheme.labelTextStyle?.resolve({
            WidgetState.selected,
          })?.color,
          scheme.primary,
        );
        expect(
          theme.navigationBarTheme.labelTextStyle?.resolve({})?.color,
          scheme.onSurfaceVariant,
        );
      },
    );

    test('given [dark theme], when [built], then matches color guidelines', () {
      final theme = AppTheme.dark();
      final scheme = theme.colorScheme;
      final semantic = theme.extension<AppSemanticColors>();

      expect(scheme.primary, const Color(0xFF60A5FA));
      expect(scheme.onPrimary, const Color(0xFF051B47));
      expect(scheme.primaryContainer, const Color(0xFF1E3A8A));
      expect(scheme.onPrimaryContainer, const Color(0xFFDBEAFE));
      expect(scheme.secondary, const Color(0xFF818CF8));
      expect(scheme.tertiary, const Color(0xFF22D3EE));
      expect(scheme.surface, const Color(0xFF090F1D));
      expect(scheme.surfaceContainerLow, const Color(0xFF0F172A));
      expect(scheme.surfaceContainerHigh, const Color(0xFF1E293B));
      expect(scheme.onSurface, const Color(0xFFF8FAFC));
      expect(scheme.onSurfaceVariant, const Color(0xFF94A3B8));
      expect(scheme.outlineVariant, const Color(0xFF334155));
      expect(scheme.error, const Color(0xFFF87171));
      expect(scheme.errorContainer, const Color(0xFF7F1D1D));
      expect(scheme.scrim, const Color(0xFF050B18));

      expect(semantic, AppSemanticColors.dark);
    });
  });

  group('AppSemanticColors', () {
    test(
      'given [copyWith], when [overridden], then updates only specified colors',
      () {
        final updated = AppSemanticColors.light.copyWith(
          successBg: const Color(0xFF000001),
          neutralFg: const Color(0xFF000002),
        );

        expect(updated.successBg, const Color(0xFF000001));
        expect(updated.successFg, AppSemanticColors.light.successFg);
        expect(updated.neutralFg, const Color(0xFF000002));
        expect(updated.neutralBg, AppSemanticColors.light.neutralBg);

        final unchanged = AppSemanticColors.light.copyWith();
        expect(unchanged.successBg, AppSemanticColors.light.successBg);
        expect(unchanged.neutralFg, AppSemanticColors.light.neutralFg);
      },
    );

    test(
      'given [lerp], when [called with other or null], then interpolates cleanly',
      () {
        expect(
          AppSemanticColors.light.lerp(null, 0.5),
          same(AppSemanticColors.light),
        );

        final mid = AppSemanticColors.light.lerp(AppSemanticColors.dark, 0.5);
        expect(
          mid.successBg,
          Color.lerp(
            AppSemanticColors.light.successBg,
            AppSemanticColors.dark.successBg,
            0.5,
          ),
        );
        expect(
          mid.warningFg,
          Color.lerp(
            AppSemanticColors.light.warningFg,
            AppSemanticColors.dark.warningFg,
            0.5,
          ),
        );
      },
    );
  });
}
