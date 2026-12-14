import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_semantic_colors.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';

/// App color schemes and component themes aligned with color-guidelines.md.
/// Feature code reads colors only from `Theme.of(context).colorScheme` or
/// `AppSemanticColors` (MO-UI-003).
abstract final class AppTheme {
  static const Color _seed = Color(0xFF2563EB);

  static final ColorScheme _lightScheme = ColorScheme.fromSeed(seedColor: _seed)
      .copyWith(
        primary: const Color(0xFF2563EB),
        onPrimary: const Color(0xFFFFFFFF),
        primaryContainer: const Color(0xFFDBEAFE),
        onPrimaryContainer: const Color(0xFF1E3A8A),
        secondary: const Color(0xFF4F46E5),
        onSecondary: const Color(0xFFFFFFFF),
        tertiary: const Color(0xFF0891B2),
        onTertiary: const Color(0xFFFFFFFF),
        surface: const Color(0xFFF8FAFC),
        surfaceContainerLowest: const Color(0xFFFFFFFF),
        surfaceContainerLow: const Color(0xFFFFFFFF),
        surfaceContainer: const Color(0xFFF1F5F9),
        surfaceContainerHigh: const Color(0xFFF1F5F9),
        surfaceContainerHighest: const Color(0xFFE2E8F0),
        onSurface: const Color(0xFF0F172A),
        onSurfaceVariant: const Color(0xFF64748B),
        outline: const Color(0xFFCBD5E1),
        outlineVariant: const Color(0xFFE2E8F0),
        error: const Color(0xFFDC2626),
        onError: const Color(0xFFFFFFFF),
        errorContainer: const Color(0xFFFEE2E2),
        onErrorContainer: const Color(0xFFB91C1C),
        scrim: const Color(0xFF050B18),
        shadow: const Color(0xFF050B18),
      );

  static final ColorScheme _darkScheme =
      ColorScheme.fromSeed(
        seedColor: _seed,
        brightness: Brightness.dark,
      ).copyWith(
        primary: const Color(0xFF60A5FA),
        onPrimary: const Color(0xFF051B47),
        primaryContainer: const Color(0xFF1E3A8A),
        onPrimaryContainer: const Color(0xFFDBEAFE),
        secondary: const Color(0xFF818CF8),
        onSecondary: const Color(0xFF051B47),
        tertiary: const Color(0xFF22D3EE),
        onTertiary: const Color(0xFF051B47),
        surface: const Color(0xFF090F1D),
        surfaceContainerLowest: const Color(0xFF050B18),
        surfaceContainerLow: const Color(0xFF0F172A),
        surfaceContainer: const Color(0xFF1E293B),
        surfaceContainerHigh: const Color(0xFF1E293B),
        surfaceContainerHighest: const Color(0xFF334155),
        onSurface: const Color(0xFFF8FAFC),
        onSurfaceVariant: const Color(0xFF94A3B8),
        outline: const Color(0xFF475569),
        outlineVariant: const Color(0xFF334155),
        error: const Color(0xFFF87171),
        onError: const Color(0xFF450A0A),
        errorContainer: const Color(0xFF7F1D1D),
        onErrorContainer: const Color(0xFFFCA5A5),
        scrim: const Color(0xFF050B18),
        shadow: const Color(0xFF050B18),
      );

  static ThemeData light() => _build(_lightScheme, AppSemanticColors.light);

  static ThemeData dark() => _build(_darkScheme, AppSemanticColors.dark);

  static ThemeData _build(
    ColorScheme scheme,
    AppSemanticColors semanticColors,
  ) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRoundness.md),
    );
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      extensions: [semanticColors],
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRoundness.lg),
          side: BorderSide(color: scheme.outlineVariant, width: AppSize.border),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        surfaceTintColor: scheme.surfaceContainerLow.withValues(alpha: 0),
        indicatorColor: scheme.primaryContainer,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppTextStyle.caption.copyWith(
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRoundness.md),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(AppSize.buttonHeight),
          shape: shape,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(AppSize.buttonHeight),
          shape: shape,
        ),
      ),
    );
  }
}
