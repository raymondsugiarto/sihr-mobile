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
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/widget/overtime_request_tile.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_bloc.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_event.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';
import 'package:hr_mobile/src/modules/overtime_summary/widget/overtime_summary_card.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Overtime home: the month's approved total on top, my requests of the
/// chosen month below (PRD FR-6.1, FR-6.4).
class SearchOvertimeScreen extends StatefulWidget {
  const SearchOvertimeScreen({super.key, this.today});

  final DateTime? today;

  @override
  State<SearchOvertimeScreen> createState() => _SearchOvertimeScreenState();
}

class _SearchOvertimeScreenState extends State<SearchOvertimeScreen> {
  final OvertimeBloc bloc = getIt<OvertimeBloc>();
  final OvertimeSummaryBloc summaryBloc = getIt<OvertimeSummaryBloc>();
  late DateTime month;
  List<OvertimeRequestRes> items = const [];
  OvertimeSummaryRes? summary;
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
    summaryBloc.close();
    super.dispose();
  }

  void handleLoad() {
    summaryBloc.add(
      OvertimeSummaryEvent.findByFilter(
        params: OvertimeSummaryFilterReq(
          month: DateFormat('yyyy-MM').format(month),
        ),
      ),
    );
    bloc.add(
      OvertimeEvent.findByFilter(
        params: OvertimeRequestFilterReq(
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
    final created = await context.push<bool>(AppRoute.createOvertime.path);
    if (created == true && mounted) {
      handleLoad();
    }
  }

  Future<void> handleDetail(OvertimeRequestRes request) async {
    final changed = await context.push<bool>(
      AppRoute.detailOvertime.path,
      extra: request,
    );
    if (changed == true && mounted) {
      handleLoad();
    }
  }

  void handleSummaryListener(
    BuildContext context,
    BlocState<dynamic, OvertimeSummaryEvent> state,
  ) {
    state.whenOrNull(
      success: (data, _) {
        if (data is OvertimeSummaryRes) {
          setState(() => summary = data);
        }
      },
      error: (error) => showError(context, error.message),
    );
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, OvertimeEvent> state,
  ) {
    state.whenOrNull(
      success: (data, _) {
        if (data is PaginationResult<OvertimeRequestRes>) {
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
    BlocState<dynamic, OvertimeEvent> state,
  ) {
    final error = state.whenOrNull(error: (e) => e);
    if (!loaded && error == null) {
      return const AppLoadingScreen();
    }
    if (error != null && items.isEmpty && summary == null) {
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
          OvertimeSummaryCard(
            monthLabel: AppFormatUtils.monthYear(month, context),
            summary: summary,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('overtime.search.requests'.tr(), style: AppTextStyle.title),
          const SizedBox(height: AppSpacing.sm),
          for (final request in items) ...[
            OvertimeRequestTile(
              request: request,
              onTap: () => handleDetail(request),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          if (items.isEmpty)
            Text(
              'overtime.search.empty'.tr(),
              style: AppTextStyle.body.copyWith(color: scheme.onSurfaceVariant),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('overtime.search.title'.tr())),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: handleCreate,
        icon: const Icon(Icons.add),
        label: Text('overtime.search.new'.tr()),
      ),
      body:
          BlocListener<
            OvertimeSummaryBloc,
            BlocState<dynamic, OvertimeSummaryEvent>
          >(
            bloc: summaryBloc,
            listener: handleSummaryListener,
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
                      BlocConsumer<
                        OvertimeBloc,
                        BlocState<dynamic, OvertimeEvent>
                      >(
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
