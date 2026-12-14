import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_empty_content.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_error_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_loading_screen.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_period_switcher.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_bloc.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_event.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_event_type.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/widget/attendance_day_tile.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_draft_dto.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Monthly attendance history (PRD FR-3.9). Tapping a past day that is missing
/// a clock event opens a correction request for it.
class SearchAttendanceScreen extends StatefulWidget {
  const SearchAttendanceScreen({super.key, this.today});

  final DateTime? today;

  @override
  State<SearchAttendanceScreen> createState() => _SearchAttendanceScreenState();
}

class _SearchAttendanceScreenState extends State<SearchAttendanceScreen> {
  final AttendanceBloc bloc = getIt<AttendanceBloc>();
  late final DateTime today;
  late DateTime month;

  @override
  void initState() {
    super.initState();
    today = AppDateRange.dateOnly(widget.today ?? DateTime.now());
    month = AppDateRange.startOfMonth(today);
    handleLoad();
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  void handleLoad() {
    final end = AppDateRange.endOfMonth(month);
    bloc.add(
      AttendanceEvent.findByFilter(
        params: AttendanceDayFilterReq(
          startDate: AppFormatUtils.apiDate(month),
          endDate: AppFormatUtils.apiDate(end.isAfter(today) ? today : end),
        ),
      ),
    );
  }

  void handleMonth(int delta) {
    setState(() => month = DateTime(month.year, month.month + delta));
    handleLoad();
  }

  void handleTap(AttendanceDayRes day) {
    final date = AppFormatUtils.parseApiDate(day.date);
    if (!date.isBefore(today)) {
      return;
    }
    final AttendanceEventType? missing = day.clockIn == null
        ? AttendanceEventType.clockIn
        : day.clockOut == null
        ? AttendanceEventType.clockOut
        : null;
    context.push(
      AppRoute.createAttendanceCorrection.path,
      extra: AttendanceCorrectionDraftDto(date: date, eventType: missing),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, AttendanceEvent> state,
  ) {
    return state.maybeWhen(
      success: (data, _) {
        final days = data is PaginationResult<AttendanceDayRes>
            ? data.items.reversed.toList()
            : <AttendanceDayRes>[];
        if (days.isEmpty) {
          return AppEmptyContent(message: 'attendance.search.empty'.tr());
        }
        return RefreshIndicator(
          onRefresh: () async => handleLoad(),
          child: ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (_, i) => AttendanceDayTile(
              day: days[i],
              onTap: () => handleTap(days[i]),
            ),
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
    final isCurrentMonth = month == AppDateRange.startOfMonth(today);
    return Scaffold(
      appBar: AppBar(
        title: Text('attendance.search.title'.tr()),
        actions: [
          IconButton(
            tooltip: 'attendance.search.corrections'.tr(),
            icon: const Icon(Icons.edit_calendar_outlined),
            onPressed: () =>
                context.push(AppRoute.searchAttendanceCorrection.path),
          ),
        ],
      ),
      body: Column(
        children: [
          AppPeriodSwitcher(
            label: AppFormatUtils.monthYear(month, context),
            previousTooltip: MaterialLocalizations.of(
              context,
            ).previousMonthTooltip,
            nextTooltip: MaterialLocalizations.of(context).nextMonthTooltip,
            onPrevious: () => handleMonth(-1),
            onNext: isCurrentMonth ? null : () => handleMonth(1),
          ),
          Expanded(
            child:
                BlocBuilder<
                  AttendanceBloc,
                  BlocState<dynamic, AttendanceEvent>
                >(bloc: bloc, builder: handleBuilder),
          ),
        ],
      ),
    );
  }
}
