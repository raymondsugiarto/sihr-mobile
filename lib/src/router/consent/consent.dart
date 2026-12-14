import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/core/modules/consent/screen/create_consent_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// The location consent screen, pushed after sign-in or when a clock action
/// needs it.
final List<RouteBase> consentRoutes = [
  GoRoute(
    name: AppRoute.createConsent.name,
    path: AppRoute.createConsent.path,
    builder: (_, _) => const CreateConsentScreen(),
  ),
];
