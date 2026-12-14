import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';

/// App bar bell with an unread badge. Refreshes the count when it appears, when
/// the app returns to the foreground and after the list screen closes.
class NotificationBellButton extends StatefulWidget {
  const NotificationBellButton({super.key});

  /// Counts above this show as `99+`.
  static const int maxBadge = 99;

  @override
  State<NotificationBellButton> createState() => _NotificationBellButtonState();
}

class _NotificationBellButtonState extends State<NotificationBellButton>
    with WidgetsBindingObserver {
  final NotificationBloc bloc = getIt<NotificationBloc>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    handleRefresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    bloc.close();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      handleRefresh();
    }
  }

  void handleRefresh() => bloc.add(const NotificationEvent.findUnreadCount());

  Future<void> handleOpen() async {
    await context.push(AppRoute.searchNotification.path);
    if (mounted) {
      handleRefresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: bloc.unreadCount,
      builder: (context, count, _) {
        final label = count > 0
            ? 'notification.bell.label_unread'.tr(
                namedArgs: {'count': '$count'},
              )
            : 'notification.bell.label'.tr();
        return IconButton(
          tooltip: label,
          onPressed: handleOpen,
          icon: Badge(
            isLabelVisible: count > 0,
            label: Text(
              count > NotificationBellButton.maxBadge
                  ? '${NotificationBellButton.maxBadge}+'
                  : '$count',
            ),
            child: const Icon(Icons.notifications_outlined),
          ),
        );
      },
    );
  }
}
