import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_period_switcher.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/roster/bloc/roster_bloc.dart';
import 'package:hr_mobile/src/modules/roster/bloc/roster_event.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_filter_req.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_res.dart';
import 'package:hr_mobile/src/modules/roster/widget/roster_day_tile.dart';

/// The employee's own roster, one week at a time (PRD FR-4.5).
class SearchRosterScreen extends StatefulWidget {
  const SearchRosterScreen({super.key, this.today});

  final DateTime? today;

  @override
  State<SearchRosterScreen> createState() => _SearchRosterScreenState();
}

class _SearchRosterScreenState extends State<SearchRosterScreen> {
  final RosterBloc bloc = getIt<RosterBloc>();
  late final DateTime today;
  late DateTime weekStart;

  @override
  void initState() {
    super.initState();
    today = AppDateRange.dateOnly(widget.today ?? DateTime.now());
    weekStart = AppDateRange.startOfWeek(today);
    handleLoad();
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  DateTime get weekEnd => AppDateRange.endOfWeek(weekStart);

  void handleLoad() {
    bloc.add(
      RosterEvent.findByFilter(
        params: RosterFilterReq(
          startDate: AppFormatUtils.apiDate(weekStart),
          endDate: AppFormatUtils.apiDate(weekEnd),
        ),
      ),
    );
  }

  void handleWeek(int delta) {
    setState(() => weekStart = weekStart.add(Duration(days: 7 * delta)));
    handleLoad();
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, RosterEvent> state,
  ) {
    return state.maybeWhen(
      success: (data, _) {
        final roster = data is RosterRes ? data : null;
        final days = AppDateRange.days(weekStart, weekEnd);
        return RefreshIndicator(
          onRefresh: () async => handleLoad(),
          child: ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (_, i) {
              final key = AppFormatUtils.apiDate(days[i]);
              return RosterDayTile(
                date: days[i],
                assignment: roster?.assignmentOn(key),
                holiday: roster?.holidayOn(key),
                isToday: days[i] == today,
              );
            },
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
    final label =
        '${AppFormatUtils.dayMonth(weekStart, context)} - '
        '${AppFormatUtils.dayMonth(weekEnd, context)}';
    return Scaffold(
      appBar: AppBar(title: Text('roster.search.title'.tr())),
      body: Column(
        children: [
          AppPeriodSwitcher(
            label: label,
            previousTooltip: MaterialLocalizations.of(
              context,
            ).previousPageTooltip,
            nextTooltip: MaterialLocalizations.of(context).nextPageTooltip,
            onPrevious: () => handleWeek(-1),
            onNext: () => handleWeek(1),
          ),
          Expanded(
            child: BlocBuilder<RosterBloc, BlocState<dynamic, RosterEvent>>(
              bloc: bloc,
              builder: handleBuilder,
            ),
          ),
        ],
      ),
    );
  }
}
