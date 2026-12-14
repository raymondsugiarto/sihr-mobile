import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/screen/create_leave_screen.dart';
import 'package:hr_mobile/src/modules/leave/screen/detail_leave_screen.dart';
import 'package:hr_mobile/src/modules/leave/screen/search_leave_screen.dart';
import 'package:hr_mobile/src/modules/leave_calendar/screen/search_leave_calendar_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/build_screen.dart';

/// Leave is not a tab: it opens from the Profile tab (see README).
final List<RouteBase> leaveRoutes = [
  GoRoute(
    name: AppRoute.searchLeave.name,
    path: AppRoute.searchLeave.path,
    builder: (_, _) => const SearchLeaveScreen(),
  ),
  GoRoute(
    name: AppRoute.createLeave.name,
    path: AppRoute.createLeave.path,
    builder: (_, _) => const CreateLeaveScreen(),
  ),
  GoRoute(
    name: AppRoute.detailLeave.name,
    path: AppRoute.detailLeave.path,
    builder: (_, state) => buildScreen<LeaveRequestRes>(
      data: state.extra,
      builder: (request) => request == null
          ? const SearchLeaveScreen()
          : DetailLeaveScreen(request: request),
    ),
  ),
  GoRoute(
    name: AppRoute.searchLeaveCalendar.name,
    path: AppRoute.searchLeaveCalendar.path,
    builder: (_, _) => const SearchLeaveCalendarScreen(),
  ),
];
