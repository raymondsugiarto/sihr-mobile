/// Calendar helpers for week and month ranges (dates without time).
abstract final class AppDateRange {
  static DateTime dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  /// Monday of the ISO week that contains [value].
  static DateTime startOfWeek(DateTime value) {
    final day = dateOnly(value);
    return day.subtract(Duration(days: day.weekday - DateTime.monday));
  }

  static DateTime endOfWeek(DateTime value) =>
      startOfWeek(value).add(const Duration(days: 6));

  static DateTime startOfMonth(DateTime value) =>
      DateTime(value.year, value.month);

  static DateTime endOfMonth(DateTime value) =>
      DateTime(value.year, value.month + 1, 0);

  /// Every date from [start] to [end], inclusive.
  static List<DateTime> days(DateTime start, DateTime end) {
    final first = dateOnly(start);
    final count = dateOnly(end).difference(first).inDays + 1;
    return List<DateTime>.generate(
      count < 0 ? 0 : count,
      (i) => DateTime(first.year, first.month, first.day + i),
    );
  }
}
