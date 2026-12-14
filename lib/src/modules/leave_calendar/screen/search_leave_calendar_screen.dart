import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_empty_content.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_period_switcher.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_bloc.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_event.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_res.dart';
import 'package:hr_mobile/src/modules/leave_calendar/widget/leave_calendar_day_tile.dart';

/// The employee's own leave for one month, grouped by date (PRD FR-5.7).
class SearchLeaveCalendarScreen extends StatefulWidget {
  const SearchLeaveCalendarScreen({super.key, this.today});

  final DateTime? today;

  @override
  State<SearchLeaveCalendarScreen> createState() =>
      _SearchLeaveCalendarScreenState();
}

class _SearchLeaveCalendarScreenState extends State<SearchLeaveCalendarScreen> {
  final LeaveCalendarBloc bloc = getIt<LeaveCalendarBloc>();
  late DateTime month;

  @override
  void initState() {
    super.initState();
    month = AppDateRange.startOfMonth(widget.today ?? DateTime.now());
    handleLoad();
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  void handleLoad() {
    bloc.add(
      LeaveCalendarEvent.findByFilter(
        params: LeaveCalendarFilterReq(
          startDate: AppFormatUtils.apiDate(month),
          endDate: AppFormatUtils.apiDate(AppDateRange.endOfMonth(month)),
        ),
      ),
    );
  }

  void handleMonth(int delta) {
    setState(() => month = DateTime(month.year, month.month + delta));
    handleLoad();
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, LeaveCalendarEvent> state,
  ) {
    return state.maybeWhen(
      success: (data, _) {
        final days = data is LeaveCalendarRes ? data.days : const [];
        if (days.isEmpty) {
          return AppEmptyContent(message: 'leave.calendar.empty'.tr());
        }
        return RefreshIndicator(
          onRefresh: () async => handleLoad(),
          child: ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (_, i) => LeaveCalendarDayTile(day: days[i]),
          ),
        );
      },
      error: (error) => AppErrorScreen(
        message: error.message,
        retryLabel: 'common.retry'.tr(),
        onRetry: handleLoad,
      ),
      orElse: () => const AppLoadingScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('leave.calendar.title'.tr())),
      body: Column(
        children: [
          AppPeriodSwitcher(
            label: AppFormatUtils.monthYear(month, context),
            previousTooltip: MaterialLocalizations.of(
              context,
            ).previousPageTooltip,
            nextTooltip: MaterialLocalizations.of(context).nextPageTooltip,
            onPrevious: () => handleMonth(-1),
            onNext: () => handleMonth(1),
          ),
          Expanded(
            child:
                BlocBuilder<
                  LeaveCalendarBloc,
                  BlocState<dynamic, LeaveCalendarEvent>
                >(bloc: bloc, builder: handleBuilder),
          ),
        ],
      ),
    );
  }
}
