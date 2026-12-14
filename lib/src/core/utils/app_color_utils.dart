import 'package:material_ui/material_ui.dart';

/// Colors that come from data (for example a shift colour set by HR).
abstract final class AppColorUtils {
  /// Parses `#RRGGBB`; returns [fallback] for anything else.
  static Color fromHex(String? hex, Color fallback) {
    if (hex == null) {
      return fallback;
    }
    final value = hex.replaceFirst('#', '');
    if (value.length != 6) {
      return fallback;
    }
    final parsed = int.tryParse(value, radix: 16);
    return parsed == null ? fallback : Color(0xFF000000 | parsed);
  }
}
