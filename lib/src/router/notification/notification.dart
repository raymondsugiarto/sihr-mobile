import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/notification/screen/search_notification_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Notifications are not a tab: the bell on the Today and Profile screens
/// opens the list.
final List<RouteBase> notificationRoutes = [
  GoRoute(
    name: AppRoute.searchNotification.name,
    path: AppRoute.searchNotification.path,
    builder: (_, _) => const SearchNotificationScreen(),
  ),
];
