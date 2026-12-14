import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_day_status.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:hr_mobile/src/modules/attendance/widget/approval_status_chip.dart';

/// Today's shift window and clock-in / clock-out summary card.
class TodaySummaryCard extends StatelessWidget {
  const TodaySummaryCard({super.key, required this.date, required this.day});

  final DateTime date;
  final AttendanceDayRes? day;

  String _shift(AttendanceDayRes? value) {
    if (value == null) {
      return 'attendance.clock.no_shift'.tr();
    }
    if (value.dayStatus == AttendanceDayStatus.dayOff) {
      return 'attendance.clock.day_off'.tr();
    }
    if (value.holidayName != null) {
      return value.holidayName!;
    }
    final start = value.scheduledStart;
    final end = value.scheduledEnd;
    if (value.shiftName == null || start == null || end == null) {
      return 'attendance.clock.no_shift'.tr();
    }
    return '${value.shiftName}  ${AppFormatUtils.time(start)} - ${AppFormatUtils.time(end)}';
  }

  IconData _shiftIcon(AttendanceDayRes? value) {
    if (value?.dayStatus == AttendanceDayStatus.dayOff) {
      return Icons.weekend_outlined;
    }
    if (value?.holidayName != null) {
      return Icons.celebration_outlined;
    }
    return Icons.schedule_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final value = day;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ShiftHeader(
            icon: _shiftIcon(value),
            shiftText: _shift(value),
            workedMinutes: value?.workedMinutes ?? 0,
          ),
          Divider(height: AppSpacing.lg, color: scheme.outlineVariant),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _ClockTime(
                  label: 'attendance.clock.clocked_in'.tr(),
                  icon: Icons.login,
                  event: value?.clockIn,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _ClockTime(
                  label: 'attendance.clock.clocked_out'.tr(),
                  icon: Icons.logout,
                  event: value?.clockOut,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShiftHeader extends StatelessWidget {
  const _ShiftHeader({
    required this.icon,
    required this.shiftText,
    required this.workedMinutes,
  });

  final IconData icon;
  final String shiftText;
  final int workedMinutes;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(AppRoundness.md),
          ),
          child: Icon(
            icon,
            color: scheme.onPrimaryContainer,
            size: AppSize.iconMd,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'attendance.clock.shift_label'.tr(),
                style: AppTextStyle.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                shiftText,
                style: AppTextStyle.bodyStrong.copyWith(
                  color: scheme.onSurface,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
        if (workedMinutes > 0) ...[
          const SizedBox(width: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppRoundness.full),
            ),
            child: Text(
              'attendance.search.worked'.tr(
                args: [AppFormatUtils.duration(workedMinutes)],
              ),
              style: AppTextStyle.caption.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _ClockTime extends StatelessWidget {
  const _ClockTime({
    required this.label,
    required this.icon,
    required this.event,
  });

  final String label;
  final IconData icon;
  final AttendanceEventRes? event;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final value = event;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRoundness.md),
        border: Border.all(color: scheme.outlineVariant, width: AppSize.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: AppSize.iconSm,
                color: value == null ? scheme.onSurfaceVariant : scheme.primary,
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyle.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value == null
                ? 'attendance.clock.not_yet'.tr()
                : AppFormatUtils.time(value.occurredAt, context),
            style: AppTextStyle.headline.copyWith(
              color: value == null ? scheme.onSurfaceVariant : scheme.onSurface,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if (value != null) ...[
            const SizedBox(height: AppSpacing.xs),
            ApprovalStatusChip(status: value.approvalStatus),
          ],
        ],
      ),
    );
  }
}
