import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';

/// Quick-access links below the hero clock button on the Today tab.
class TodayQuickActions extends StatelessWidget {
  const TodayQuickActions({
    super.key,
    required this.onRequestCorrection,
    required this.onOpenRoster,
  });

  final VoidCallback onRequestCorrection;
  final VoidCallback onOpenRoster;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: _QuickActionTile(
            icon: Icons.edit_calendar_outlined,
            label: 'attendance.clock.quick_correction'.tr(),
            badgeColor: scheme.primaryContainer,
            iconColor: scheme.onPrimaryContainer,
            onTap: onRequestCorrection,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _QuickActionTile(
            icon: Icons.calendar_month_outlined,
            label: 'attendance.clock.quick_roster'.tr(),
            badgeColor: scheme.secondaryContainer,
            iconColor: scheme.onSecondaryContainer,
            onTap: onOpenRoster,
          ),
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.badgeColor,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color badgeColor;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(AppRoundness.sm),
            ),
            child: Icon(icon, color: iconColor, size: AppSize.iconMd),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.bodyStrong.copyWith(color: scheme.onSurface),
            ),
          ),
          Icon(
            Icons.chevron_right,
            size: AppSize.iconSm,
            color: scheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
