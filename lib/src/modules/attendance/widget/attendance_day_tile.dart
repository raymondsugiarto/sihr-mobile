import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_status_chip.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/widget/attendance_day_status_chip.dart';

/// One day in the attendance history.
class AttendanceDayTile extends StatelessWidget {
  const AttendanceDayTile({super.key, required this.day, this.onTap});

  final AttendanceDayRes day;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final date = AppFormatUtils.parseApiDate(day.date);
    final times = [
      day.clockIn == null
          ? '--:--'
          : AppFormatUtils.time(day.clockIn!.occurredAt, context),
      day.clockOut == null
          ? '--:--'
          : AppFormatUtils.time(day.clockOut!.occurredAt, context),
    ].join('  -  ');
    final subtitle = day.holidayName ?? day.shiftName;
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  AppFormatUtils.date(date, context),
                  style: AppTextStyle.bodyStrong,
                ),
              ),
              AttendanceDayStatusChip(status: day.dayStatus),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppSpacing.xxs),
            Text(
              subtitle,
              style: AppTextStyle.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Text(times, style: AppTextStyle.title),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              if (day.isLate)
                AppStatusChip(
                  label: 'attendance.search.late'.tr(
                    args: [AppFormatUtils.duration(day.lateMinutes)],
                  ),
                  tone: AppStatusTone.warning,
                ),
              if (day.isEarlyLeave)
                AppStatusChip(
                  label: 'attendance.search.early_leave'.tr(
                    args: [AppFormatUtils.duration(day.earlyLeaveMinutes)],
                  ),
                  tone: AppStatusTone.warning,
                ),
              if (day.missingClockOut)
                AppStatusChip(
                  label: 'attendance.search.missing_clock_out'.tr(),
                  tone: AppStatusTone.danger,
                ),
              if (day.workedMinutes > 0)
                AppStatusChip(
                  label: 'attendance.search.worked'.tr(
                    args: [AppFormatUtils.duration(day.workedMinutes)],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
