import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/attendance/widget/approval_status_chip.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/widget/overtime_source_chip.dart';

/// One overtime request in the list: date, time range, source, status and
/// requested versus paid time.
class OvertimeRequestTile extends StatelessWidget {
  const OvertimeRequestTile({super.key, required this.request, this.onTap});

  final OvertimeRequestRes request;
  final VoidCallback? onTap;

  /// `18:00 - 20:10`, with a next-day marker when the end is after midnight.
  static String timeRange(OvertimeRequestRes request) {
    final range = '${request.startTime} - ${request.endTime}';
    return request.crossesMidnight
        ? '$range ${'overtime.tile.next_day'.tr()}'
        : range;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final requested = 'overtime.tile.requested'.tr(
      args: [AppFormatUtils.duration(request.minutes)],
    );
    final paid = 'overtime.tile.paid'.tr(
      args: [AppFormatUtils.duration(request.paidMinutes)],
    );
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    OvertimeSourceChip(source: request.overtimeSource),
                    ApprovalStatusChip(status: request.approvalStatus),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            AppFormatUtils.date(
              AppFormatUtils.parseApiDate(request.workDate),
              context,
            ),
            style: AppTextStyle.title,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(timeRange(request), style: AppTextStyle.body),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            '$requested - $paid',
            style: AppTextStyle.body.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
