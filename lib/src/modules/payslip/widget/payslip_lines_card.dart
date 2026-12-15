import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_line_item.dart';
import 'package:material_ui/material_ui.dart';

/// A titled section of payslip lines (earnings or deductions) with its total.
class PayslipLinesCard extends StatelessWidget {
  const PayslipLinesCard({
    super.key,
    required this.title,
    required this.totalLabel,
    required this.total,
    required this.lines,
  });

  final String title;
  final String totalLabel;
  final int total;
  final List<PayslipLineItem> lines;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyle.title),
          const SizedBox(height: AppSpacing.sm),
          for (final line in lines)
            _AmountRow(label: line.name, amount: line.amount),
          const Divider(height: AppSpacing.lg, thickness: AppSize.border),
          _AmountRow(
            label: totalLabel,
            amount: total,
            style: AppTextStyle.bodyStrong.copyWith(color: scheme.onSurface),
          ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({required this.label, required this.amount, this.style});

  final String label;
  final int amount;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final text = style ?? AppTextStyle.body;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: text)),
          const SizedBox(width: AppSpacing.md),
          Text(AppFormatUtils.rupiah(amount), style: text),
        ],
      ),
    );
  }
}
