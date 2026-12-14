import 'package:material_ui/material_ui.dart';

/// Semantic HR domain badge colors (color-guidelines.md §3).
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.successBg,
    required this.successFg,
    required this.warningBg,
    required this.warningFg,
    required this.dangerBg,
    required this.dangerFg,
    required this.infoBg,
    required this.infoFg,
    required this.neutralBg,
    required this.neutralFg,
  });

  final Color successBg;
  final Color successFg;
  final Color warningBg;
  final Color warningFg;
  final Color dangerBg;
  final Color dangerFg;
  final Color infoBg;
  final Color infoFg;
  final Color neutralBg;
  final Color neutralFg;

  static const AppSemanticColors light = AppSemanticColors(
    successBg: Color(0xFFDCFCE7),
    successFg: Color(0xFF15803D),
    warningBg: Color(0xFFFEF3C7),
    warningFg: Color(0xFF92400E),
    dangerBg: Color(0xFFFEE2E2),
    dangerFg: Color(0xFFB91C1C),
    infoBg: Color(0xFFDBEAFE),
    infoFg: Color(0xFF1D4ED8),
    neutralBg: Color(0xFFF1F5F9),
    neutralFg: Color(0xFF475569),
  );

  static const AppSemanticColors dark = AppSemanticColors(
    successBg: Color(0xFF14532D),
    successFg: Color(0xFF4ADE80),
    warningBg: Color(0xFF78350F),
    warningFg: Color(0xFFFBBF24),
    dangerBg: Color(0xFF7F1D1D),
    dangerFg: Color(0xFFFCA5A5),
    infoBg: Color(0xFF1E3A8A),
    infoFg: Color(0xFF60A5FA),
    neutralBg: Color(0xFF1E293B),
    neutralFg: Color(0xFF94A3B8),
  );

  @override
  AppSemanticColors copyWith({
    Color? successBg,
    Color? successFg,
    Color? warningBg,
    Color? warningFg,
    Color? dangerBg,
    Color? dangerFg,
    Color? infoBg,
    Color? infoFg,
    Color? neutralBg,
    Color? neutralFg,
  }) => AppSemanticColors(
    successBg: successBg ?? this.successBg,
    successFg: successFg ?? this.successFg,
    warningBg: warningBg ?? this.warningBg,
    warningFg: warningFg ?? this.warningFg,
    dangerBg: dangerBg ?? this.dangerBg,
    dangerFg: dangerFg ?? this.dangerFg,
    infoBg: infoBg ?? this.infoBg,
    infoFg: infoFg ?? this.infoFg,
    neutralBg: neutralBg ?? this.neutralBg,
    neutralFg: neutralFg ?? this.neutralFg,
  );

  @override
  AppSemanticColors lerp(covariant AppSemanticColors? other, double t) {
    if (other == null) {
      return this;
    }
    return AppSemanticColors(
      successBg: Color.lerp(successBg, other.successBg, t)!,
      successFg: Color.lerp(successFg, other.successFg, t)!,
      warningBg: Color.lerp(warningBg, other.warningBg, t)!,
      warningFg: Color.lerp(warningFg, other.warningFg, t)!,
      dangerBg: Color.lerp(dangerBg, other.dangerBg, t)!,
      dangerFg: Color.lerp(dangerFg, other.dangerFg, t)!,
      infoBg: Color.lerp(infoBg, other.infoBg, t)!,
      infoFg: Color.lerp(infoFg, other.infoFg, t)!,
      neutralBg: Color.lerp(neutralBg, other.neutralBg, t)!,
      neutralFg: Color.lerp(neutralFg, other.neutralFg, t)!,
    );
  }
}
