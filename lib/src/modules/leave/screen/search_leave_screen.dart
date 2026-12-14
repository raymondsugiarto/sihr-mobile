import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_period_switcher.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_request_tile.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_bloc.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_event.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';
import 'package:hr_mobile/src/modules/leave_balance/widget/leave_balance_card.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Leave home: my balances for the year on top, my requests of the chosen
/// month below (PRD FR-5.2, FR-5.3).
class SearchLeaveScreen extends StatefulWidget {
  const SearchLeaveScreen({super.key, this.today});

  final DateTime? today;

  @override
  State<SearchLeaveScreen> createState() => _SearchLeaveScreenState();
}

class _SearchLeaveScreenState extends State<SearchLeaveScreen> {
  final LeaveBloc bloc = getIt<LeaveBloc>();
  final LeaveBalanceBloc balanceBloc = getIt<LeaveBalanceBloc>();
  late DateTime month;
  List<LeaveRequestRes> items = const [];
  List<LeaveBalanceRes> balances = const [];
  bool loaded = false;

  @override
  void initState() {
    super.initState();
    month = AppDateRange.startOfMonth(widget.today ?? DateTime.now());
    handleLoad();
  }

  @override
  void dispose() {
    bloc.close();
    balanceBloc.close();
    super.dispose();
  }

  void handleLoad() {
    balanceBloc.add(
      LeaveBalanceEvent.findByFilter(
        params: LeaveBalanceFilterReq(year: month.year),
      ),
    );
    bloc.add(
      LeaveEvent.findByFilter(
        params: LeaveRequestFilterReq(
          startDate: AppFormatUtils.apiDate(month),
          endDate: AppFormatUtils.apiDate(AppDateRange.endOfMonth(month)),
          page: 1,
          pageSize: 100,
        ),
      ),
    );
  }

  void handleMonth(int delta) {
    setState(() => month = DateTime(month.year, month.month + delta));
    handleLoad();
  }

  Future<void> handleCreate() async {
    final created = await context.push<bool>(AppRoute.createLeave.path);
    if (created == true && mounted) {
      handleLoad();
    }
  }

  Future<void> handleDetail(LeaveRequestRes request) async {
    final changed = await context.push<bool>(
      AppRoute.detailLeave.path,
      extra: request,
    );
    if (changed == true && mounted) {
      handleLoad();
    }
  }

  void handleBalanceListener(
    BuildContext context,
    BlocState<dynamic, LeaveBalanceEvent> state,
  ) {
    state.whenOrNull(
      success: (data, _) {
        if (data is List<LeaveBalanceRes>) {
          setState(() => balances = data);
        }
      },
      error: (error) => showError(context, error.message),
    );
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, LeaveEvent> state,
  ) {
    state.whenOrNull(
      success: (data, _) {
        if (data is PaginationResult<LeaveRequestRes>) {
          setState(() {
            items = data.items;
            loaded = true;
          });
        }
      },
      error: (_) => setState(() => loaded = true),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, LeaveEvent> state,
  ) {
    final error = state.whenOrNull(error: (e) => e);
    if (!loaded && error == null) {
      return const AppLoadingScreen();
    }
    if (error != null && items.isEmpty && balances.isEmpty) {
      return AppErrorScreen(
        message: error.message,
        retryLabel: 'common.retry'.tr(),
        onRetry: handleLoad,
      );
    }
    final scheme = Theme.of(context).colorScheme;
    return RefreshIndicator(
      onRefresh: () async => handleLoad(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text(
            'leave.search.balances'.tr(args: ['${month.year}']),
            style: AppTextStyle.title,
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final balance in balances) ...[
            LeaveBalanceCard(balance: balance),
            const SizedBox(height: AppSpacing.sm),
          ],
          if (balances.isEmpty)
            Text(
              'leave.search.no_balances'.tr(),
              style: AppTextStyle.body.copyWith(color: scheme.onSurfaceVariant),
            ),
          const SizedBox(height: AppSpacing.md),
          Text('leave.search.requests'.tr(), style: AppTextStyle.title),
          const SizedBox(height: AppSpacing.sm),
          for (final request in items) ...[
            LeaveRequestTile(
              request: request,
              onTap: () => handleDetail(request),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          if (items.isEmpty)
            Text(
              'leave.search.empty'.tr(),
              style: AppTextStyle.body.copyWith(color: scheme.onSurfaceVariant),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('leave.search.title'.tr()),
        actions: [
          IconButton(
            tooltip: 'leave.search.calendar'.tr(),
            icon: const Icon(Icons.calendar_month_outlined),
            onPressed: () => context.push(AppRoute.searchLeaveCalendar.path),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: handleCreate,
        icon: const Icon(Icons.add),
        label: Text('leave.search.new'.tr()),
      ),
      body:
          BlocListener<LeaveBalanceBloc, BlocState<dynamic, LeaveBalanceEvent>>(
            bloc: balanceBloc,
            listener: handleBalanceListener,
            child: Column(
              children: [
                AppPeriodSwitcher(
                  label: AppFormatUtils.monthYear(month, context),
                  previousTooltip: MaterialLocalizations.of(
                    context,
                  ).previousPageTooltip,
                  nextTooltip: MaterialLocalizations.of(
                    context,
                  ).nextPageTooltip,
                  onPrevious: () => handleMonth(-1),
                  onNext: () => handleMonth(1),
                ),
                Expanded(
                  child:
                      BlocConsumer<LeaveBloc, BlocState<dynamic, LeaveEvent>>(
                        bloc: bloc,
                        listener: handleListener,
                        builder: handleBuilder,
                      ),
                ),
              ],
            ),
          ),
    );
  }
}
