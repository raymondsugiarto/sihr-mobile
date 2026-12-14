import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_detail_item.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/attendance/widget/approval_status_chip.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/widget/overtime_request_tile.dart';
import 'package:hr_mobile/src/modules/overtime/widget/overtime_source_chip.dart';

/// Read-only details of an overtime request.
class OvertimeRequestSummary extends StatelessWidget {
  const OvertimeRequestSummary({super.key, required this.request});

  final OvertimeRequestRes request;

  @override
  Widget build(BuildContext context) {
    final verified = request.verifiedMinutes;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'overtime.detail.title'.tr(),
                  style: AppTextStyle.title,
                ),
              ),
              ApprovalStatusChip(status: request.approvalStatus),
            ],
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: OvertimeSourceChip(source: request.overtimeSource),
          ),
          AppDetailItem(
            label: 'overtime.detail.date'.tr(),
            value: AppFormatUtils.date(
              AppFormatUtils.parseApiDate(request.workDate),
              context,
            ),
          ),
          AppDetailItem(
            label: 'overtime.detail.time'.tr(),
            value: OvertimeRequestTile.timeRange(request),
          ),
          AppDetailItem(
            label: 'overtime.detail.requested'.tr(),
            value: AppFormatUtils.duration(request.minutes),
          ),
          AppDetailItem(
            label: 'overtime.detail.paid'.tr(),
            value: AppFormatUtils.duration(request.paidMinutes),
          ),
          if (verified != null)
            AppDetailItem(
              label: 'overtime.detail.verified'.tr(),
              value: AppFormatUtils.duration(verified),
            ),
          AppDetailItem(
            label: 'overtime.detail.reason'.tr(),
            value: request.reason,
          ),
          if (request.reviewNote.isNotEmpty)
            AppDetailItem(
              label: 'overtime.detail.review_note'.tr(),
              value: request.reviewNote,
            ),
          if (request.cancelNote.isNotEmpty)
            AppDetailItem(
              label: 'overtime.detail.cancel_note'.tr(),
              value: request.cancelNote,
            ),
        ],
      ),
    );
  }
}
