import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/core/modules/session/screen/create_session_screen.dart';
import 'package:hr_mobile/src/core/modules/session/screen/forgot_password_session_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';

final List<RouteBase> sessionRoutes = [
  GoRoute(
    name: AppRoute.createSession.name,
    path: AppRoute.createSession.path,
    builder: (_, _) => const CreateSessionScreen(),
  ),
  GoRoute(
    name: AppRoute.forgotPasswordSession.name,
    path: AppRoute.forgotPasswordSession.path,
    builder: (_, _) => const ForgotPasswordSessionScreen(),
  ),
];
