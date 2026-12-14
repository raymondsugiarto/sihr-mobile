import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/attendance/screen/clock_attendance_screen.dart';
import 'package:hr_mobile/src/modules/attendance/screen/search_attendance_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Bottom-navigation tab: today / clock.
final StatefulShellBranch clockAttendanceBranch = StatefulShellBranch(
  routes: [
    GoRoute(
      name: AppRoute.clockAttendance.name,
      path: AppRoute.clockAttendance.path,
      builder: (_, _) => const ClockAttendanceScreen(),
    ),
  ],
);

/// Bottom-navigation tab: attendance history.
final StatefulShellBranch searchAttendanceBranch = StatefulShellBranch(
  routes: [
    GoRoute(
      name: AppRoute.searchAttendance.name,
      path: AppRoute.searchAttendance.path,
      builder: (_, _) => const SearchAttendanceScreen(),
    ),
  ],
);
