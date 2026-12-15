import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/router/attendance/attendance.dart';
import 'package:hr_mobile/src/router/attendance_correction/attendance_correction.dart';
import 'package:hr_mobile/src/router/consent/consent.dart';
import 'package:hr_mobile/src/router/leave/leave.dart';
import 'package:hr_mobile/src/router/notification/notification.dart';
import 'package:hr_mobile/src/router/overtime/overtime.dart';
import 'package:hr_mobile/src/router/payslip/payslip.dart';
import 'package:hr_mobile/src/router/profile/profile.dart';
import 'package:hr_mobile/src/router/roster/roster.dart';
import 'package:hr_mobile/src/ui/main_shell.dart';

final List<RouteBase> privateRoutes = [
  StatefulShellRoute.indexedStack(
    builder: (_, _, shell) => MainShell(navigationShell: shell),
    branches: [
      clockAttendanceBranch,
      searchAttendanceBranch,
      searchRosterBranch,
      detailProfileBranch,
    ],
  ),
  ...attendanceCorrectionRoutes,
  ...leaveRoutes,
  ...overtimeRoutes,
  ...notificationRoutes,
  ...payslipRoutes,
  ...consentRoutes,
  ...profileRoutes,
];
