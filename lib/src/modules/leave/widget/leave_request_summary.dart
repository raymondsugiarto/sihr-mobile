import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_detail_item.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/attendance/widget/approval_status_chip.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_request_tile.dart';

/// Read-only details of a leave request with its per-day breakdown.
class LeaveRequestSummary extends StatelessWidget {
  const LeaveRequestSummary({super.key, required this.request});

  final LeaveRequestRes request;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(request.leaveTypeName, style: AppTextStyle.title),
              ),
              ApprovalStatusChip(status: request.approvalStatus),
            ],
          ),
          AppDetailItem(
            label: 'leave.detail.period'.tr(),
            value: LeaveRequestTile.period(request, context),
          ),
          AppDetailItem(
            label: 'leave.detail.days'.tr(),
            value: 'leave.days'.tr(args: [LeaveRequestTile.days(request.days)]),
          ),
          AppDetailItem(
            label: 'leave.detail.reason'.tr(),
            value: request.reason,
          ),
          if (request.reviewNote.isNotEmpty)
            AppDetailItem(
              label: 'leave.detail.review_note'.tr(),
              value: request.reviewNote,
            ),
          if (request.cancelNote.isNotEmpty)
            AppDetailItem(
              label: 'leave.detail.cancel_note'.tr(),
              value: request.cancelNote,
            ),
          if (request.breakdown.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'leave.detail.breakdown'.tr(),
              style: AppTextStyle.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            for (final day in request.breakdown)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppFormatUtils.date(
                          AppFormatUtils.parseApiDate(day.date),
                          context,
                        ),
                        style: AppTextStyle.body,
                      ),
                    ),
                    Text(
                      'leave.days'.tr(args: [LeaveRequestTile.days(day.units)]),
                      style: AppTextStyle.body,
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}
