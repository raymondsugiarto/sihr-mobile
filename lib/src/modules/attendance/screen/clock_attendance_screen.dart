import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_snackbar.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_date_range.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_bloc.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_event.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:hr_mobile/src/modules/attendance/widget/clock_button.dart';
import 'package:hr_mobile/src/modules/attendance/widget/clock_reason_dialog.dart';
import 'package:hr_mobile/src/modules/attendance/widget/today_hero_header.dart';
import 'package:hr_mobile/src/modules/attendance/widget/today_quick_actions.dart';
import 'package:hr_mobile/src/modules/attendance/widget/today_summary_card.dart';
import 'package:hr_mobile/src/modules/notification/widget/notification_bell_button.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Home tab: today's shift and the clock in / clock out button (PRD 6.1).
class ClockAttendanceScreen extends StatefulWidget {
  const ClockAttendanceScreen({super.key, this.today});

  /// Overrides "today" (tests).
  final DateTime? today;

  @override
  State<ClockAttendanceScreen> createState() => _ClockAttendanceScreenState();
}

class _ClockAttendanceScreenState extends State<ClockAttendanceScreen> {
  final AttendanceBloc bloc = getIt<AttendanceBloc>();
  late final DateTime today;
  late DateTime displayTime;
  AttendanceDayRes? day;
  bool isClocking = false;

  @override
  void initState() {
    super.initState();
    final referenceNow = widget.today ?? DateTime.now();
    today = AppDateRange.dateOnly(referenceNow);
    displayTime = referenceNow;
    handleRefresh();
  }

  @override
  void didUpdateWidget(covariant ClockAttendanceScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.today != oldWidget.today) {
      displayTime = widget.today ?? DateTime.now();
    }
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  void handleRefresh() {
    if (widget.today == null && mounted) {
      setState(() => displayTime = DateTime.now());
    }
    final date = AppFormatUtils.apiDate(today);
    bloc.add(
      AttendanceEvent.findByFilter(
        params: AttendanceDayFilterReq(startDate: date, endDate: date),
      ),
    );
  }

  void handleClock({String? reason}) {
    setState(() => isClocking = true);
    bloc.add(
      day?.clockIn == null
          ? AttendanceEvent.clockIn(reason: reason)
          : AttendanceEvent.clockOut(reason: reason),
    );
  }

  Future<void> handleError(BuildContext context, AppError error) async {
    final wasClocking = isClocking;
    setState(() => isClocking = false);
    if (wasClocking && error.type == AppErrorType.reasonRequired) {
      final reason = await ClockReasonDialog.show(context);
      if (!mounted || reason == null) {
        return;
      }
      handleClock(reason: reason);
      return;
    }
    if (wasClocking && error.type == AppErrorType.locationConsentRequired) {
      final accepted = await context.push<bool>(AppRoute.createConsent.path);
      if (!mounted) {
        return;
      }
      if (accepted == true) {
        handleClock();
        return;
      }
    }
    if (context.mounted) {
      showError(context, error.message);
    }
  }

  void handleClocked(
    BuildContext context,
    AttendanceEventRes event,
    bool isIn,
  ) {
    setState(() => isClocking = false);
    final message = event.approvalStatus == ApprovalStatus.pending
        ? 'attendance.clock.success_pending'
        : isIn
        ? 'attendance.clock.success_in'
        : 'attendance.clock.success_out';
    showSuccess(context, message.tr());
    handleRefresh();
  }

  void handleListener(
    BuildContext context,
    BlocState<dynamic, AttendanceEvent> state,
  ) {
    state.whenOrNull(
      success: (data, event) => event.whenOrNull(
        findByFilter: (_) {
          if (data is PaginationResult<AttendanceDayRes>) {
            setState(() => day = data.items.isEmpty ? null : data.items.first);
          }
        },
        clockIn: (_) =>
            handleClocked(context, data as AttendanceEventRes, true),
        clockOut: (_) =>
            handleClocked(context, data as AttendanceEventRes, false),
      ),
      error: (error) => handleError(context, error),
    );
  }

  Widget handleBuilder(
    BuildContext context,
    BlocState<dynamic, AttendanceEvent> state,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final done = day?.clockIn != null && day?.clockOut != null;
    final isOut = day?.clockIn != null;
    return RefreshIndicator(
      onRefresh: () async => handleRefresh(),
      child: ListView(
        padding: EdgeInsets.zero,
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          TodayHeroHeader(
            now: displayTime,
            status: day?.dayStatus,
            trailing: const NotificationBellButton(),
            summaryChild: TodaySummaryCard(date: today, day: day),
          ),
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: ClockButton(
              label: done
                  ? 'attendance.clock.done'.tr()
                  : isOut
                  ? 'attendance.clock.clock_out'.tr()
                  : 'attendance.clock.clock_in'.tr(),
              icon: done ? Icons.check : (isOut ? Icons.logout : Icons.login),
              isOut: isOut,
              isLoading: isClocking && state.isLoading,
              onPressed: done || state.isLoading ? null : handleClock,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: TodayQuickActions(
              onRequestCorrection: () =>
                  context.push(AppRoute.createAttendanceCorrection.path),
              onOpenRoster: () => context.go(AppRoute.searchRoster.path),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: AppSize.iconSm,
                  color: scheme.primary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(
                    'attendance.clock.location_note'.tr(),
                    textAlign: TextAlign.center,
                    style: AppTextStyle.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: BlocConsumer<AttendanceBloc, BlocState<dynamic, AttendanceEvent>>(
          bloc: bloc,
          listener: handleListener,
          builder: handleBuilder,
        ),
      ),
    );
  }
}
