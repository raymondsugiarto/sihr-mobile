import 'package:easy_localization/easy_localization.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:material_ui/material_ui.dart';

/// Payslip header: period, company, employee and the take-home pay in large type.
class PayslipSummaryCard extends StatelessWidget {
  const PayslipSummaryCard({super.key, required this.payslip});

  final PayslipDetailRes payslip;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final muted = AppTextStyle.body.copyWith(color: scheme.onSurfaceVariant);
    final company = payslip.companyName;
    final employee = [
      ?payslip.employeeName,
      ?payslip.employeeNumber,
    ].where((part) => part.isNotEmpty).join(' - ');
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppFormatUtils.period(payslip.period, context),
            style: AppTextStyle.title,
          ),
          if (company != null && company.isNotEmpty)
            Text(company, style: muted),
          if (employee.isNotEmpty) Text(employee, style: muted),
          const SizedBox(height: AppSpacing.md),
          Text('payslip.detail.net'.tr(), style: muted),
          const SizedBox(height: AppSpacing.xs),
          Text(
            AppFormatUtils.rupiah(payslip.net),
            key: const ValueKey('payslip-net'),
            style: AppTextStyle.hero.copyWith(color: scheme.primary),
          ),
        ],
      ),
    );
  }
}
