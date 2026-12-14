import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/notification/enum/notification_type.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Where a notification leads (PRD 3.7 deep link). A tab target replaces the
/// stack with `go`; any other target is pushed on top.
class NotificationTarget {
  const NotificationTarget(this.route, {this.isTab = false});

  final AppRoute route;
  final bool isTab;

  void open(GoRouter router) =>
      isTab ? router.go(route.path) : router.push(route.path);
}

/// The single type-to-screen mapping, shared by the in-app list and any push
/// tap handler. Returns null for account notifications and unknown types.
NotificationTarget? notificationTargetFor(String? type) {
  switch (NotificationType.fromValue(type)) {
    case NotificationType.leaveSubmitted:
    case NotificationType.leaveReviewed:
    case NotificationType.leaveCancelled:
      return const NotificationTarget(AppRoute.searchLeave);
    case NotificationType.overtimeSubmitted:
    case NotificationType.overtimeReviewed:
    case NotificationType.overtimeCancelled:
      return const NotificationTarget(AppRoute.searchOvertime);
    case NotificationType.attendanceCorrectionSubmitted:
    case NotificationType.attendanceCorrectionReviewed:
      return const NotificationTarget(AppRoute.searchAttendanceCorrection);
    case NotificationType.attendancePendingApproval:
    case NotificationType.attendanceReviewed:
      return const NotificationTarget(AppRoute.searchAttendance, isTab: true);
    case NotificationType.rosterPublished:
    case NotificationType.rosterChanged:
      return const NotificationTarget(AppRoute.searchRoster, isTab: true);
    case NotificationType.accountInvite:
    case NotificationType.accountPasswordReset:
    case null:
      return null;
  }
}
