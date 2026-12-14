import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_draft_dto.dart';
import 'package:hr_mobile/src/modules/attendance_correction/screen/create_attendance_correction_screen.dart';
import 'package:hr_mobile/src/modules/attendance_correction/screen/search_attendance_correction_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/build_screen.dart';

final List<RouteBase> attendanceCorrectionRoutes = [
  GoRoute(
    name: AppRoute.searchAttendanceCorrection.name,
    path: AppRoute.searchAttendanceCorrection.path,
    builder: (_, _) => const SearchAttendanceCorrectionScreen(),
  ),
  GoRoute(
    name: AppRoute.createAttendanceCorrection.name,
    path: AppRoute.createAttendanceCorrection.path,
    builder: (_, state) => buildScreen<AttendanceCorrectionDraftDto>(
      data: state.extra,
      builder: (draft) => CreateAttendanceCorrectionScreen(draft: draft),
    ),
  ),
];
