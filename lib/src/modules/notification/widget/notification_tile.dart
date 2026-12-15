import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/notification/enum/notification_type.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';

/// One notification in the list: icon by kind, title, body, time and an unread
/// dot. The whole tile is one accessible button.
class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.notification, this.onTap});

  final NotificationRes notification;
  final VoidCallback? onTap;

  static IconData iconFor(NotificationType? type) {
    final value = type?.value ?? '';
    if (value.startsWith('leave.')) {
      return Icons.beach_access_outlined;
    }
    if (value.startsWith('overtime.')) {
      return Icons.more_time_outlined;
    }
    if (value.startsWith('attendance.')) {
      return Icons.event_available_outlined;
    }
    if (value.startsWith('payslip.')) {
      return Icons.receipt_long_outlined;
    }
    if (value.startsWith('roster.')) {
      return Icons.calendar_month_outlined;
    }
    return Icons.notifications_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final unread = !notification.isRead;
    final created = notification.createdAt;
    final time = created == null
        ? ''
        : '${AppFormatUtils.date(created, context)} '
              '${AppFormatUtils.time(created, context)}';
    final label = [
      if (unread) 'notification.tile.unread'.tr(),
      notification.title,
      notification.body,
      time,
    ].where((part) => part.isNotEmpty).join('. ');
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: AppCard(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              iconFor(notification.notificationType),
              color: unread ? scheme.primary : scheme.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: unread ? AppTextStyle.bodyStrong : AppTextStyle.body,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    notification.body,
                    style: AppTextStyle.body.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (time.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      time,
                      style: AppTextStyle.caption.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (unread) ...[
              const SizedBox(width: AppSpacing.sm),
              Container(
                key: const ValueKey('notification-unread-dot'),
                width: AppSize.colorDot,
                height: AppSize.colorDot,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(AppRoundness.full),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
