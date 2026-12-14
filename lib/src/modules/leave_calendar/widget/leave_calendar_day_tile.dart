import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_status_chip.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_request_tile.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_day_item.dart';

/// One date of the agenda with the leave taken on it.
class LeaveCalendarDayTile extends StatelessWidget {
  const LeaveCalendarDayTile({super.key, required this.day});

  final LeaveCalendarDayItem day;

  static String _units(double units) =>
      'leave.days'.tr(args: [LeaveRequestTile.days(units)]);

  @override
  Widget build(BuildContext context) {
    final date = AppFormatUtils.parseApiDate(day.date);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppFormatUtils.date(date, context),
            style: AppTextStyle.bodyStrong,
          ),
          for (final entry in day.entries) ...[
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${entry.leaveTypeName} (${_units(entry.units)})',
                    style: AppTextStyle.body,
                  ),
                ),
                AppStatusChip(
                  label: 'approval.${entry.status}'.tr(),
                  tone: entry.status == 'approved'
                      ? AppStatusTone.success
                      : AppStatusTone.warning,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
