import 'package:easy_localization/easy_localization.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_detail_item.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:material_ui/material_ui.dart';

/// The working facts the pay was computed from.
class PayslipFactsCard extends StatelessWidget {
  const PayslipFactsCard({super.key, required this.payslip});

  final PayslipDetailRes payslip;

  /// `1` or `1.5` (no trailing zero).
  static String days(num value) =>
      value == value.roundToDouble() ? '${value.round()}' : '$value';

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('payslip.detail.facts'.tr(), style: AppTextStyle.title),
          AppDetailItem(
            label: 'payslip.detail.employed_days'.tr(),
            value: 'payslip.detail.days_of'.tr(
              namedArgs: {
                'days': '${payslip.employedDays}',
                'total': '${payslip.periodDays}',
              },
            ),
          ),
          AppDetailItem(
            label: 'payslip.detail.working_day_basis'.tr(),
            value: 'payslip.detail.days'.tr(
              namedArgs: {'days': '${payslip.workingDayBasis}'},
            ),
          ),
          AppDetailItem(
            label: 'payslip.detail.overtime'.tr(),
            value: AppFormatUtils.duration(payslip.overtimeMinutes),
          ),
          AppDetailItem(
            label: 'payslip.detail.unpaid_leave'.tr(),
            value: 'payslip.detail.days'.tr(
              namedArgs: {'days': days(payslip.unpaidLeaveDays)},
            ),
          ),
          AppDetailItem(
            label: 'payslip.detail.absent'.tr(),
            value: 'payslip.detail.days'.tr(
              namedArgs: {'days': '${payslip.absentDays}'},
            ),
          ),
        ],
      ),
    );
  }
}
