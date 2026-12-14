import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';

/// High-contrast brand header rendered over the dark abstract sign-in backdrop.
class SessionHeroHeader extends StatelessWidget {
  const SessionHeroHeader({super.key});

  static const String _logoAsset = 'assets/images/sihr-logo-white.png';

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.dark(),
      child: Builder(
        builder: (context) {
          final scheme = Theme.of(context).colorScheme;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRoundness.lg),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: AppSize.glassBlur,
                        sigmaY: AppSize.glassBlur,
                      ),
                      child: Container(
                        width: AppSize.heroBadge,
                        height: AppSize.heroBadge,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer.withValues(
                            alpha: 0.55,
                          ),
                          borderRadius: BorderRadius.circular(AppRoundness.lg),
                          border: Border.all(
                            color: scheme.primary.withValues(alpha: 0.5),
                            width: AppSize.border,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          child: Image.asset(
                            _logoAsset,
                            fit: BoxFit.contain,
                            semanticLabel: 'siHR',
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHigh.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(AppRoundness.full),
                      border: Border.all(
                        color: scheme.primary.withValues(alpha: 0.4),
                        width: AppSize.border,
                      ),
                    ),
                    child: Text(
                      'session.sign_in.brand'.tr(),
                      style: AppTextStyle.caption.copyWith(
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'session.sign_in.title'.tr(),
                style: AppTextStyle.hero.copyWith(color: scheme.onSurface),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'session.sign_in.subtitle'.tr(),
                style: AppTextStyle.body.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
