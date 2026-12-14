import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/private_routes.dart';
import 'package:hr_mobile/src/router/public_routes.dart';
import 'package:injectable/injectable.dart';

/// App router. Access is checked only in [redirect] (MO-ROUTE-004) and
/// re-evaluated whenever the session starts or ends.
@singleton
class AppRouter {
  AppRouter(this.sessionService);

  final SessionService sessionService;

  late final GoRouter router = GoRouter(
    initialLocation: AppRoute.clockAttendance.path,
    refreshListenable: sessionService,
    redirect: redirect,
    routes: [...publicRoutes, ...privateRoutes],
  );

  String? redirect(BuildContext context, GoRouterState state) =>
      redirectFor(state.matchedLocation);

  /// Where to send the user who asked for [location], or null to stay.
  String? redirectFor(String location) {
    final route = AppRoute.fromPath(location);
    final permission = route?.meta.permission;
    final isPublic = route != null && permission == null;
    if (!sessionService.isSignedIn) {
      return isPublic ? null : AppRoute.createSession.path;
    }
    if (isPublic || route == null) {
      return AppRoute.clockAttendance.path;
    }
    if (!sessionService.isAuthorizedForPermission(permission)) {
      return AppRoute.createSession.path;
    }
    return null;
  }
}
