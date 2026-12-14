/// Computed status of one work day.
enum AttendanceDayStatus {
  present('present'),
  absent('absent'),
  pendingApproval('pending_approval'),
  scheduled('scheduled'),
  dayOff('day_off'),
  holiday('holiday'),
  onLeave('on_leave'),
  noSchedule('no_schedule');

  const AttendanceDayStatus(this.value);

  final String value;

  static AttendanceDayStatus? fromValue(String? value) {
    for (final status in AttendanceDayStatus.values) {
      if (status.value == value) {
        return status;
      }
    }
    return null;
  }
}
