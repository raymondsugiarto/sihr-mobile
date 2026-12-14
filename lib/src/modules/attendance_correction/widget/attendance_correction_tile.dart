import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_button.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/attendance/widget/approval_status_chip.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_res.dart';

/// One correction request; pending requests can be cancelled.
class AttendanceCorrectionTile extends StatelessWidget {
  const AttendanceCorrectionTile({
    super.key,
    required this.correction,
    required this.onCancel,
  });

  final AttendanceCorrectionRes correction;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final date = AppFormatUtils.parseApiDate(correction.workDate);
    return AppCard(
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
              ApprovalStatusChip(status: correction.approvalStatus),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${'event_type.${correction.eventType}'.tr()}  ${AppFormatUtils.time(correction.requestedAt, context)}',
            style: AppTextStyle.title,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            correction.reason,
            style: AppTextStyle.body.copyWith(color: scheme.onSurfaceVariant),
          ),
          if (correction.reviewNote.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'correction.search.review_note'.tr(args: [correction.reviewNote]),
              style: AppTextStyle.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          if (correction.approvalStatus == ApprovalStatus.pending) ...[
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: Alignment.centerRight,
              child: AppButton(
                label: 'correction.search.cancel'.tr(),
                variant: AppButtonVariant.text,
                onPressed: onCancel,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
