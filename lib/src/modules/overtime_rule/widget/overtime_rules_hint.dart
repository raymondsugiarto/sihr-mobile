import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/modules/overtime_rule/enum/overtime_rounding_mode.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';

/// Short summary of the company overtime rules (PRD FR-6.3).
class OvertimeRulesHint extends StatelessWidget {
  const OvertimeRulesHint({super.key, required this.rule});

  final OvertimeRuleRes rule;

  String get rounding {
    if (rule.roundingMinutes <= 0) {
      return 'overtime.rules.rounding_none'.tr();
    }
    final key = rule.mode == OvertimeRoundingMode.nearest
        ? 'overtime.rules.rounding_nearest'
        : 'overtime.rules.rounding_down';
    return key.tr(args: ['${rule.roundingMinutes}']);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      color: scheme.surfaceContainerHighest,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('overtime.rules.title'.tr(), style: AppTextStyle.bodyStrong),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            'overtime.rules.hint'.tr(
              args: [
                '${rule.minDurationMinutes}',
                '${rule.maxHoursPerDay}',
                '${rule.maxHoursPerMonth}',
              ],
            ),
            style: AppTextStyle.caption,
          ),
          Text(rounding, style: AppTextStyle.caption),
        ],
      ),
    );
  }
}
