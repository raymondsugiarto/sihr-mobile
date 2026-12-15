import 'package:hr_mobile/src/router/route_metadata.dart';

/// Every route of the app (MO-ROUTE-001). Navigate with `.path` or `.name`.
enum AppRoute {
  createSession,
  forgotPasswordSession,
  clockAttendance,
  searchAttendance,
  searchAttendanceCorrection,
  createAttendanceCorrection,
  searchRoster,
  searchLeave,
  createLeave,
  detailLeave,
  searchLeaveCalendar,
  searchOvertime,
  createOvertime,
  detailOvertime,
  searchNotification,
  searchPayslip,
  detailPayslip,
  createConsent,
  detailProfile,
  updateProfile,
  changePasswordProfile;

  AppRouteMeta get meta => appRouteMetadata[name]!;

  String get path => meta.path;

  String get title => meta.title;

  /// The route whose path equals [location], if any.
  static AppRoute? fromPath(String location) {
    for (final route in AppRoute.values) {
      if (route.path == location) {
        return route;
      }
    }
    return null;
  }
}
