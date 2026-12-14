import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_day_status.dart';
import 'package:hr_mobile/src/modules/attendance/widget/attendance_day_status_chip.dart';

/// Luminous Cobalt-to-Midnight hero header with optional overlapping summary card.
class TodayHeroHeader extends StatelessWidget {
  const TodayHeroHeader({
    super.key,
    required this.now,
    required this.status,
    this.summaryChild,
    this.trailing,
  });

  static const String _heroAsset = 'assets/images/signin_bg.jpg';

  final DateTime now;
  final AttendanceDayStatus? status;
  final Widget? summaryChild;

  /// Shown after the status chip (the notification bell).
  final Widget? trailing;

  String _greetingKey(int hour) {
    if (hour < 12) {
      return 'attendance.clock.greeting_morning';
    }
    if (hour < 17) {
      return 'attendance.clock.greeting_afternoon';
    }
    return 'attendance.clock.greeting_evening';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: summaryChild == null ? 0 : AppSpacing.xl,
          child: const _HeroBackdrop(asset: _heroAsset),
        ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Theme(
                  data: AppTheme.dark(),
                  child: Builder(
                    builder: (context) => _HeroContent(
                      greetingKey: _greetingKey(now.hour),
                      now: now,
                      status: status,
                      trailing: trailing,
                    ),
                  ),
                ),
                if (summaryChild != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  summaryChild!,
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({
    required this.greetingKey,
    required this.now,
    required this.status,
    this.trailing,
  });

  final String greetingKey;
  final DateTime now;
  final AttendanceDayStatus? status;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHigh.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(AppRoundness.full),
                border: Border.all(
                  color: scheme.primary.withValues(alpha: 0.45),
                  width: AppSize.border,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.badge_outlined,
                    size: AppSize.iconSm,
                    color: scheme.onPrimaryContainer,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    'session.sign_in.brand'.tr(),
                    style: AppTextStyle.caption.copyWith(
                      color: scheme.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            AttendanceDayStatusChip(status: status),
            ?trailing,
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    greetingKey.tr(),
                    style: AppTextStyle.headline.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    AppFormatUtils.date(now, context),
                    style: AppTextStyle.body.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Text(
              AppFormatUtils.time(now, context),
              style: AppTextStyle.hero.copyWith(
                color: scheme.onSurface,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroBackdrop extends StatelessWidget {
  const _HeroBackdrop({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    final lightScheme = AppTheme.light().colorScheme;
    final darkScheme = AppTheme.dark().colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            lightScheme.primary,
            lightScheme.secondary,
            darkScheme.scrim,
          ],
          stops: const [0.0, 0.48, 1.0],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.28,
            child: Image.asset(
              asset,
              fit: BoxFit.cover,
              alignment: Alignment.topRight,
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  darkScheme.scrim.withValues(alpha: 0.35),
                  darkScheme.scrim.withValues(alpha: 0.10),
                  darkScheme.scrim.withValues(alpha: 0.60),
                ],
                stops: const [0.0, 0.45, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
