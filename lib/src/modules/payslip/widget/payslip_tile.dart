import 'package:easy_localization/easy_localization.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_status_chip.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/payslip/enum/payslip_run_status.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:material_ui/material_ui.dart';

/// One payslip in the list: period, take-home pay and the run status. The
/// whole tile is one accessible button.
class PayslipTile extends StatelessWidget {
  const PayslipTile({super.key, required this.payslip, this.onTap});

  final PayslipRes payslip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final period = AppFormatUtils.period(payslip.period, context);
    final net = AppFormatUtils.rupiah(payslip.net);
    final status = payslip.status;
    final statusLabel = status == null
        ? null
        : 'payslip.status.${status.value}'.tr();
    return Semantics(
      button: true,
      label: [period, 'payslip.list.net'.tr(), net, ?statusLabel].join('. '),
      excludeSemantics: true,
      onTap: onTap,
      child: AppCard(
        onTap: onTap,
        child: Row(
          children: [
            Icon(Icons.receipt_long_outlined, color: scheme.primary),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(period, style: AppTextStyle.bodyStrong),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'payslip.list.net'.tr(),
                    style: AppTextStyle.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(net, style: AppTextStyle.title),
                if (statusLabel != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  AppStatusChip(
                    label: statusLabel,
                    tone: status == PayslipRunStatus.locked
                        ? AppStatusTone.neutral
                        : AppStatusTone.info,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
