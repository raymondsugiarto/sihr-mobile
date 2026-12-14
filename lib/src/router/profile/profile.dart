import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/screen/change_password_profile_screen.dart';
import 'package:hr_mobile/src/modules/profile/screen/detail_profile_screen.dart';
import 'package:hr_mobile/src/modules/profile/screen/update_profile_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/build_screen.dart';

/// Bottom-navigation tab: profile.
final StatefulShellBranch detailProfileBranch = StatefulShellBranch(
  routes: [
    GoRoute(
      name: AppRoute.detailProfile.name,
      path: AppRoute.detailProfile.path,
      builder: (_, _) => const DetailProfileScreen(),
    ),
  ],
);

final List<RouteBase> profileRoutes = [
  GoRoute(
    name: AppRoute.updateProfile.name,
    path: AppRoute.updateProfile.path,
    builder: (_, state) => buildScreen<ProfileRes>(
      data: state.extra,
      builder: (profile) => UpdateProfileScreen(profile: profile),
    ),
  ),
  GoRoute(
    name: AppRoute.changePasswordProfile.name,
    path: AppRoute.changePasswordProfile.path,
    builder: (_, _) => const ChangePasswordProfileScreen(),
  ),
];
