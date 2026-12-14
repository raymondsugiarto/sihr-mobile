enum AttendanceEventType {
  clockIn('clock_in'),
  clockOut('clock_out');

  const AttendanceEventType(this.value);

  final String value;

  static AttendanceEventType? fromValue(String? value) {
    for (final type in AttendanceEventType.values) {
      if (type.value == value) {
        return type;
      }
    }
    return null;
  }
}
