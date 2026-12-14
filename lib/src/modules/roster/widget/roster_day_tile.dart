import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_status_chip.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_color_utils.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/roster/enum/roster_assignment_type.dart';
import 'package:hr_mobile/src/modules/roster/model/holiday_item.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_assignment_res.dart';

/// One day of the employee's roster week.
class RosterDayTile extends StatelessWidget {
  const RosterDayTile({
    super.key,
    required this.date,
    required this.assignment,
    required this.holiday,
    required this.isToday,
  });

  final DateTime date;
  final RosterAssignmentRes? assignment;
  final HolidayItem? holiday;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final shift = assignment?.shift;
    final type = assignment?.assignmentType;
    final String title;
    String? detail;
    Color dot = scheme.outlineVariant;
    if (type == RosterAssignmentType.shift && shift != null) {
      title = shift.name;
      detail =
          '${shift.startTime} - ${shift.endTime}'
          '${shift.crossesMidnight ? '  ${'roster.search.overnight'.tr()}' : ''}';
      dot = AppColorUtils.fromHex(shift.color, scheme.primary);
    } else if (type == RosterAssignmentType.holiday || holiday != null) {
      title = holiday?.name ?? 'attendance.status.holiday'.tr();
    } else if (type == RosterAssignmentType.dayOff) {
      title = 'roster.search.day_off'.tr();
    } else {
      title = 'roster.search.empty'.tr();
    }
    return AppCard(
      child: Row(
        children: [
          SizedBox(
            width: AppSpacing.xxl,
            child: Column(
              children: [
                Text(
                  AppFormatUtils.weekday(date, context),
                  style: AppTextStyle.caption.copyWith(
                    color: isToday ? scheme.primary : scheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  '${date.day}',
                  style: AppTextStyle.headline.copyWith(
                    color: isToday ? scheme.primary : scheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Container(
            width: AppSize.colorDot,
            height: AppSize.colorDot,
            decoration: BoxDecoration(
              color: dot,
              borderRadius: BorderRadius.circular(AppRoundness.full),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyle.bodyStrong),
                if (detail != null)
                  Text(
                    detail,
                    style: AppTextStyle.body.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
          if (assignment?.status == 'draft')
            AppStatusChip(label: 'roster.search.draft'.tr()),
        ],
      ),
    );
  }
}
