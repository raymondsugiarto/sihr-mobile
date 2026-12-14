import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/attendance/widget/approval_status_chip.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';

/// One leave request in the list: type, dates, days and status.
class LeaveRequestTile extends StatelessWidget {
  const LeaveRequestTile({super.key, required this.request, this.onTap});

  final LeaveRequestRes request;
  final VoidCallback? onTap;

  /// `10 Nov` or `10 Nov - 12 Nov`.
  static String period(LeaveRequestRes request, BuildContext context) {
    final start = AppFormatUtils.dayMonth(
      AppFormatUtils.parseApiDate(request.startDate),
      context,
    );
    if (request.startDate == request.endDate) {
      return start;
    }
    final end = AppFormatUtils.dayMonth(
      AppFormatUtils.parseApiDate(request.endDate),
      context,
    );
    return '$start - $end';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  request.leaveTypeName,
                  style: AppTextStyle.bodyStrong,
                ),
              ),
              ApprovalStatusChip(status: request.approvalStatus),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(period(request, context), style: AppTextStyle.title),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            'leave.days'.tr(args: [days(request.days)]),
            style: AppTextStyle.body.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  /// Formats a day count for display (`2`, `1.5`).
  static String days(double value) =>
      value == value.roundToDouble() ? value.toInt().toString() : '$value';
}
