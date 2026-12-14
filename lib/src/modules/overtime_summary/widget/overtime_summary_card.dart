import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';

/// The month's approved overtime: request count and paid time as `h:mm`.
class OvertimeSummaryCard extends StatelessWidget {
  const OvertimeSummaryCard({
    super.key,
    required this.monthLabel,
    required this.summary,
  });

  final String monthLabel;
  final OvertimeSummaryRes? summary;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final data = summary;
    final caption = AppTextStyle.caption.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'overtime.search.summary_title'.tr(args: [monthLabel]),
            style: AppTextStyle.title,
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('overtime.search.approved_count'.tr(), style: caption),
                    Text(
                      '${data?.requestCount ?? 0}',
                      style: AppTextStyle.headline,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('overtime.search.paid_time'.tr(), style: caption),
                    Text(
                      AppFormatUtils.clock(data?.paidMinutes ?? 0),
                      style: AppTextStyle.headline,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
