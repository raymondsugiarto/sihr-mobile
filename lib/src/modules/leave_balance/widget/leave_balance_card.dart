import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_request_tile.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';

/// Entitlement, used, pending and remaining days of one leave type.
class LeaveBalanceCard extends StatelessWidget {
  const LeaveBalanceCard({super.key, required this.balance});

  final LeaveBalanceRes balance;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final caption = AppTextStyle.caption.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return AppCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(balance.leaveTypeName, style: AppTextStyle.bodyStrong),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  'leave.balance.summary'.tr(
                    args: [
                      LeaveRequestTile.days(balance.entitlement),
                      LeaveRequestTile.days(balance.used),
                      LeaveRequestTile.days(balance.pending),
                    ],
                  ),
                  style: caption,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                LeaveRequestTile.days(balance.remaining),
                style: AppTextStyle.title.copyWith(color: scheme.primary),
              ),
              Text('leave.balance.remaining'.tr(), style: caption),
            ],
          ),
        ],
      ),
    );
  }
}
