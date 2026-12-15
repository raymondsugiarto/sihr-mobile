/// Notification kinds sent by the backend (PRD 3.7). `value` is the exact API
/// string in `notification.type`.
enum NotificationType {
  accountInvite('account.invite'),
  accountPasswordReset('account.password_reset'),
  attendancePendingApproval('attendance.pending_approval'),
  attendanceReviewed('attendance.reviewed'),
  attendanceCorrectionSubmitted('attendance.correction_submitted'),
  attendanceCorrectionReviewed('attendance.correction_reviewed'),
  rosterPublished('roster.published'),
  rosterChanged('roster.changed'),
  leaveSubmitted('leave.submitted'),
  leaveReviewed('leave.reviewed'),
  leaveCancelled('leave.cancelled'),
  overtimeSubmitted('overtime.submitted'),
  overtimeReviewed('overtime.reviewed'),
  overtimeCancelled('overtime.cancelled'),
  payslipAvailable('payslip.available');

  const NotificationType(this.value);

  final String value;

  static NotificationType? fromValue(String? value) {
    for (final type in NotificationType.values) {
      if (type.value == value) {
        return type;
      }
    }
    return null;
  }
}
