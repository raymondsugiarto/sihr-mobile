import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/screen/create_overtime_screen.dart';
import 'package:hr_mobile/src/modules/overtime/screen/detail_overtime_screen.dart';
import 'package:hr_mobile/src/modules/overtime/screen/search_overtime_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/build_screen.dart';

/// Overtime is not a tab: it opens from the Profile tab next to Leave.
final List<RouteBase> overtimeRoutes = [
  GoRoute(
    name: AppRoute.searchOvertime.name,
    path: AppRoute.searchOvertime.path,
    builder: (_, _) => const SearchOvertimeScreen(),
  ),
  GoRoute(
    name: AppRoute.createOvertime.name,
    path: AppRoute.createOvertime.path,
    builder: (_, _) => const CreateOvertimeScreen(),
  ),
  GoRoute(
    name: AppRoute.detailOvertime.name,
    path: AppRoute.detailOvertime.path,
    builder: (_, state) => buildScreen<OvertimeRequestRes>(
      data: state.extra,
      builder: (request) => request == null
          ? const SearchOvertimeScreen()
          : DetailOvertimeScreen(request: request),
    ),
  ),
];
