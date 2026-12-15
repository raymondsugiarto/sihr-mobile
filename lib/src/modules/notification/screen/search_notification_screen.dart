import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_empty_content.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_target.dart';
import 'package:hr_mobile/src/modules/notification/widget/notification_tile.dart';
import 'package:material_ui/material_ui.dart';

/// Notification inbox (PRD 3.7): All / Unread filter, paged list, pull to
/// refresh, tap to mark read and open the related screen, mark all as read.
class SearchNotificationScreen extends StatefulWidget {
  const SearchNotificationScreen({super.key});

  /// Page size of the list.
  static const int pageSize = 20;

  @override
  State<SearchNotificationScreen> createState() =>
      _SearchNotificationScreenState();
}

class _SearchNotificationScreenState extends State<SearchNotificationScreen> {
  final NotificationBloc bloc = getIt<NotificationBloc>();
  final ScrollController controller = ScrollController();
  List<NotificationRes> items = [];
  bool unreadOnly = false;
  bool loaded = false;
  bool hasMore = false;
  bool isLoadingMore = false;
  int page = 1;
  AppError? loadError;

  @override
  void initState() {
    super.initState();
    controller.addListener(handleScroll);
    handleLoad();
  }

  @override
  void dispose() {
    controller.dispose();
    bloc.close();
    super.dispose();
  }

  void handleLoad({int target = 1}) {
    if (target > 1) {
      setState(() => isLoadingMore = true);
    } else {
      isLoadingMore = false;
    }
    bloc.add(
      NotificationEvent.findByFilter(
        params: NotificationFilterReq(
          unreadOnly: unreadOnly ? true : null,
          page: target,
          pageSize: SearchNotificationScreen.pageSize,
        ),
      ),
    );
  }

  void handleScroll() {
    final position = controller.position;
    if (hasMore &&
        !isLoadingMore &&
        position.pixels >= position.maxScrollExtent - AppSpacing.xxl) {
      handleLoad(target: page + 1);
    }
  }

  void handleFilter(bool value) {
    if (value == unreadOnly) {
      return;
    }
    setState(() {
      unreadOnly = value;
      loaded = false;
      loadError = null;
      items = [];
      hasMore = false;
    });
    handleLoad();
  }

  void handleTap(NotificationRes notification) {
    if (!notification.isRead) {
      bloc.add(NotificationEvent.read(id: notification.id));
    }
    notificationTargetFor(
      notification.type,
      id: notification.data?.id,
    )?.open(GoRouter.of(context));
  }

  void handleLoaded(PaginationResult<NotificationRes> data, int target) {
    if (target > 1 && target != page + 1) {
      return;
    }
    setState(() {
      items = target == 1 ? data.items : [...items, ...data.items];
      page = data.pagination.page;
      hasMore = data.pagination.page < data.pagination.totalPages;
      isLoadingMore = false;
      loaded = true;
      loadError = null;
    });
  }

  void handleRead(NotificationRes data) {
    setState(() {
      items = [for (final item in items) item.id == data.id ? data : item];
    });
  }

  void handleReadAll() {
    setState(() {
      items = unreadOnly
          ? []
          : [
              for (final item in items)
                item..readAt = item.readAt ?? DateTime.now(),
            ];
      hasMore = unreadOnly ? false : hasMore;
    });
    showSuccess(context, 'notification.search.all_read'.tr());
  }

  void handleFailed(AppError error) {
    final inline = isLoadingMore || items.isNotEmpty;
    setState(() {
      isLoadingMore = false;
      loaded = true;
      loadError = inline ? null : error;
    });
    if (inline) {
      showError(context, error.message);
    }
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, NotificationEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findByFilter: (params) {
          if ((params.unreadOnly ?? false) == unreadOnly &&
              data is PaginationResult<NotificationRes>) {
            handleLoaded(data, params.page ?? 1);
          }
        },
        read: (_) {
          if (data is NotificationRes) {
            handleRead(data);
          }
        },
        readAll: handleReadAll,
      ),
      error: handleFailed,
    );
  }

  Widget handleList() {
    final scheme = Theme.of(context).colorScheme;
    if (items.isEmpty) {
      return LayoutBuilder(
        builder: (context, constraints) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: constraints.maxHeight,
              child: AppEmptyContent(
                icon: Icons.notifications_none,
                message: unreadOnly
                    ? 'notification.search.empty_unread'.tr()
                    : 'notification.search.empty'.tr(),
              ),
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      controller: controller,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: items.length + (isLoadingMore ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        if (index >= items.length) {
          return Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Center(
              child: CircularProgressIndicator(color: scheme.primary),
            ),
          );
        }
        final item = items[index];
        return NotificationTile(
          notification: item,
          onTap: () => handleTap(item),
        );
      },
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, NotificationEvent> state,
  ) {
    if (!loaded) {
      return const AppLoadingScreen();
    }
    final error = loadError;
    if (error != null && items.isEmpty) {
      return AppErrorScreen(
        message: error.message,
        retryLabel: 'common.retry'.tr(),
        onRetry: () {
          setState(() {
            loaded = false;
            loadError = null;
          });
          handleLoad();
        },
      );
    }
    return RefreshIndicator(
      onRefresh: () async => handleLoad(),
      child: handleList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('notification.search.title'.tr()),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            tooltip: 'notification.search.mark_all'.tr(),
            onPressed: () => bloc.add(const NotificationEvent.readAll()),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: SegmentedButton<bool>(
              segments: [
                ButtonSegment(
                  value: false,
                  label: Text('notification.search.filter_all'.tr()),
                ),
                ButtonSegment(
                  value: true,
                  label: Text('notification.search.filter_unread'.tr()),
                ),
              ],
              selected: {unreadOnly},
              onSelectionChanged: (selection) => handleFilter(selection.first),
            ),
          ),
          Expanded(
            child:
                BlocConsumer<
                  NotificationBloc,
                  BlocState<dynamic, NotificationEvent>
                >(bloc: bloc, listener: handleListener, builder: handleBuilder),
          ),
        ],
      ),
    );
  }
}
