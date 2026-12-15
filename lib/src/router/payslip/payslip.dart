import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/payslip/screen/detail_payslip_screen.dart';
import 'package:hr_mobile/src/modules/payslip/screen/search_payslip_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/build_screen.dart';

/// Payslips are not a tab: they open from the Profile tab, or from a
/// `payslip.available` notification (the extra is the payslip id).
final List<RouteBase> payslipRoutes = [
  GoRoute(
    name: AppRoute.searchPayslip.name,
    path: AppRoute.searchPayslip.path,
    builder: (_, _) => const SearchPayslipScreen(),
  ),
  GoRoute(
    name: AppRoute.detailPayslip.name,
    path: AppRoute.detailPayslip.path,
    builder: (_, state) => buildScreen<String>(
      data: state.extra,
      builder: (id) => id == null
          ? const SearchPayslipScreen()
          : DetailPayslipScreen(id: id),
    ),
  ),
];
