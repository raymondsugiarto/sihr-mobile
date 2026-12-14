import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/typography/app_font_size.dart';

/// Text styles built on the font size scale; colors come from the theme.
abstract final class AppTextStyle {
  static const TextStyle caption = TextStyle(fontSize: AppFontSize.sm);
  static const TextStyle body = TextStyle(fontSize: AppFontSize.md);
  static const TextStyle bodyStrong = TextStyle(
    fontSize: AppFontSize.md,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle title = TextStyle(
    fontSize: AppFontSize.lg,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle headline = TextStyle(
    fontSize: AppFontSize.xl,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle hero = TextStyle(
    fontSize: AppFontSize.xxl,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle display = TextStyle(
    fontSize: AppFontSize.display,
    fontWeight: FontWeight.w700,
  );
}
