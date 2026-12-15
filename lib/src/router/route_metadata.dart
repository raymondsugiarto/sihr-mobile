import 'package:material_ui/material_ui.dart';

/// Route path, title key, tab icon and permission (MO-ROUTE-001).
/// A route without [permission] is public.
class AppRouteMeta {
  const AppRouteMeta({
    required this.path,
    required this.title,
    this.icon,
    this.selectedIcon,
    this.permission,
  });

  final String path;
  final String title;
  final IconData? icon;
  final IconData? selectedIcon;
  final String? permission;
}

const String _attendance = 'hr.attendance.*';
const String _correction = 'hr.attendance_correction.*';
const String _roster = 'hr.roster.*';
const String _leave = 'hr.leave.*';
const String _overtime = 'hr.overtime.*';
const String _profile = 'hr.profile.*';
const String _notification = 'hr.notification.*';
const String _payslip = 'hr.payslip.*';
const String _consent = 'hr.consent.*';

const Map<String, AppRouteMeta> appRouteMetadata = {
  'createSession': AppRouteMeta(
    path: '/create-session',
    title: 'session.sign_in.title',
  ),
  'forgotPasswordSession': AppRouteMeta(
    path: '/forgot-password-session',
    title: 'session.forgot.title',
  ),
  'clockAttendance': AppRouteMeta(
    path: '/clock-attendance',
    title: 'nav.today',
    icon: Icons.fingerprint,
    permission: _attendance,
  ),
  'searchAttendance': AppRouteMeta(
    path: '/search-attendance',
    title: 'nav.attendance',
    icon: Icons.event_available_outlined,
    selectedIcon: Icons.event_available,
    permission: _attendance,
  ),
  'searchAttendanceCorrection': AppRouteMeta(
    path: '/search-attendance-correction',
    title: 'correction.search.title',
    permission: _correction,
  ),
  'createAttendanceCorrection': AppRouteMeta(
    path: '/create-attendance-correction',
    title: 'correction.create.title',
    permission: _correction,
  ),
  'searchRoster': AppRouteMeta(
    path: '/search-roster',
    title: 'nav.roster',
    icon: Icons.calendar_month_outlined,
    selectedIcon: Icons.calendar_month,
    permission: _roster,
  ),
  'searchLeave': AppRouteMeta(
    path: '/search-leave',
    title: 'leave.search.title',
    permission: _leave,
  ),
  'createLeave': AppRouteMeta(
    path: '/create-leave',
    title: 'leave.create.title',
    permission: _leave,
  ),
  'detailLeave': AppRouteMeta(
    path: '/detail-leave',
    title: 'leave.detail.title',
    permission: _leave,
  ),
  'searchLeaveCalendar': AppRouteMeta(
    path: '/search-leave-calendar',
    title: 'leave.calendar.title',
    permission: _leave,
  ),
  'searchOvertime': AppRouteMeta(
    path: '/search-overtime',
    title: 'overtime.search.title',
    permission: _overtime,
  ),
  'createOvertime': AppRouteMeta(
    path: '/create-overtime',
    title: 'overtime.create.title',
    permission: _overtime,
  ),
  'detailOvertime': AppRouteMeta(
    path: '/detail-overtime',
    title: 'overtime.detail.title',
    permission: _overtime,
  ),
  'searchNotification': AppRouteMeta(
    path: '/search-notification',
    title: 'notification.search.title',
    permission: _notification,
  ),
  'searchPayslip': AppRouteMeta(
    path: '/search-payslip',
    title: 'payslip.search.title',
    permission: _payslip,
  ),
  'detailPayslip': AppRouteMeta(
    path: '/detail-payslip',
    title: 'payslip.detail.title',
    permission: _payslip,
  ),
  'createConsent': AppRouteMeta(
    path: '/create-consent',
    title: 'consent.location.app_bar',
    permission: _consent,
  ),
  'detailProfile': AppRouteMeta(
    path: '/detail-profile',
    title: 'nav.profile',
    icon: Icons.person_outline,
    selectedIcon: Icons.person,
    permission: _profile,
  ),
  'updateProfile': AppRouteMeta(
    path: '/update-profile',
    title: 'profile.update.title',
    permission: _profile,
  ),
  'changePasswordProfile': AppRouteMeta(
    path: '/change-password-profile',
    title: 'profile.password.title',
    permission: _profile,
  ),
};
