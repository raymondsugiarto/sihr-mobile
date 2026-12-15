import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Locale-aware date and time formatting (MO-I18N-002).
abstract final class AppFormatUtils {
  static String _locale(BuildContext? context) => context == null
      ? Intl.getCurrentLocale()
      : Localizations.maybeLocaleOf(context)?.toLanguageTag() ??
            Intl.getCurrentLocale();

  /// `Mon, 30 Nov 2026`
  static String date(DateTime value, [BuildContext? context]) =>
      DateFormat.yMMMEd(_locale(context)).format(value.toLocal());

  /// `30 Nov`
  static String dayMonth(DateTime value, [BuildContext? context]) =>
      DateFormat.MMMd(_locale(context)).format(value.toLocal());

  /// `November 2026`
  static String monthYear(DateTime value, [BuildContext? context]) =>
      DateFormat.yMMMM(_locale(context)).format(value.toLocal());

  /// `Mon`
  static String weekday(DateTime value, [BuildContext? context]) =>
      DateFormat.E(_locale(context)).format(value.toLocal());

  /// `08:05`
  static String time(DateTime value, [BuildContext? context]) =>
      DateFormat.Hm(_locale(context)).format(value.toLocal());

  /// API date `2026-11-30`.
  static String apiDate(DateTime value) =>
      DateFormat('yyyy-MM-dd').format(value);

  /// API time `18:30` (24-hour, locale independent).
  static String apiTime(DateTime value) => DateFormat('HH:mm').format(value);

  /// Parses an API date `2026-11-30` as a local calendar date.
  static DateTime parseApiDate(String value) =>
      DateFormat('yyyy-MM-dd').parse(value);

  /// `1:05` (hours:minutes) from minutes, for totals.
  static String clock(int minutes) {
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '${minutes ~/ 60}:$m';
  }

  /// `7h 45m` from minutes.
  static String duration(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return h > 0 ? '${h}h ${m}m' : '${m}m';
  }

  /// Indonesian rupiah with dot grouping: `Rp 1.234.567` (`-Rp 1.234` when
  /// negative). Amounts are whole rupiah; the format does not depend on the
  /// device locale (MO-I18N-002).
  static String rupiah(int amount) {
    final digits = amount.abs().toString();
    final grouped = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        grouped.write('.');
      }
      grouped.write(digits[i]);
    }
    return '${amount < 0 ? '-' : ''}Rp $grouped';
  }

  /// Parses an API period `2026-11` as the first day of that month, or null.
  static DateTime? parsePeriod(String value) {
    final match = RegExp(r'^(\d{4})-(\d{2})$').firstMatch(value);
    if (match == null) {
      return null;
    }
    final month = int.parse(match.group(2)!);
    if (month < 1 || month > 12) {
      return null;
    }
    return DateTime(int.parse(match.group(1)!), month);
  }

  /// `November 2026` for an API period `2026-11`; the raw value if malformed.
  static String period(String value, [BuildContext? context]) {
    final parsed = parsePeriod(value);
    return parsed == null ? value : monthYear(parsed, context);
  }
}
