/// Client-side failures with a fixed, translatable message (MO-ERR-002).
///
/// [message] is a translation key resolved by `AppError.message`.
enum AppErrorType {
  unknown('errors.default'),
  network('errors.network'),
  sessionExpired('errors.session_expired'),
  notAnEmployee('errors.not_an_employee'),
  locationServiceDisabled('errors.location_service_disabled'),
  locationPermissionDenied('errors.location_permission_denied'),
  reasonRequired('errors.reason_required'),
  locationConsentRequired('errors.location_consent_required'),
  leaveOverlap('errors.leave_overlap'),
  leaveBalanceChanged('errors.leave_balance_changed'),
  leaveInsufficientBalance('errors.leave_insufficient_balance'),
  leaveNoBalance('errors.leave_no_balance'),
  leaveTypeUnavailable('errors.leave_type_unavailable'),
  leaveAttachmentRequired('errors.leave_attachment_required'),
  leaveAttachmentInvalid('errors.leave_attachment_invalid'),
  leaveNoWorkingDays('errors.leave_no_working_days'),
  leaveStartTooEarly('errors.leave_start_too_early'),
  leaveDateRange('errors.leave_date_range'),
  leaveHalfDay('errors.leave_half_day'),
  leaveNotCancellable('errors.leave_not_cancellable'),
  overtimeBelowMinimum('errors.overtime_below_minimum'),
  overtimeDailyLimit('errors.overtime_daily_limit'),
  overtimeMonthlyLimit('errors.overtime_monthly_limit'),
  overtimeRoundsToZero('errors.overtime_rounds_to_zero'),
  overtimeOverlap('errors.overtime_overlap'),
  overtimeOnLeave('errors.overtime_on_leave'),
  overtimeOverlapsShift('errors.overtime_overlaps_shift'),
  overtimeClaimNoSchedule('errors.overtime_claim_no_schedule'),
  overtimeClaimNoClock('errors.overtime_claim_no_clock'),
  overtimeClaimNothingWorked('errors.overtime_claim_nothing_worked'),
  overtimeClaimNotVerified('errors.overtime_claim_not_verified'),
  overtimeDateWindow('errors.overtime_date_window'),
  overtimeNotOver('errors.overtime_not_over'),
  overtimeAlreadyOver('errors.overtime_already_over'),
  overtimeNotCancellable('errors.overtime_not_cancellable');

  const AppErrorType(this.message);

  final String message;
}
