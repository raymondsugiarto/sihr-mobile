import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/roster/screen/search_roster_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Bottom-navigation tab: roster.
final StatefulShellBranch searchRosterBranch = StatefulShellBranch(
  routes: [
    GoRoute(
      name: AppRoute.searchRoster.name,
      path: AppRoute.searchRoster.path,
      builder: (_, _) => const SearchRosterScreen(),
    ),
  ],
);
