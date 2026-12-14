import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';

/// Hero circular clock in / clock out action with subtle concentric halo ring.
class ClockButton extends StatelessWidget {
  const ClockButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
    this.isOut = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOut;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled = onPressed != null && !isLoading;
    final accent = isOut ? scheme.tertiary : scheme.primary;
    final haloColor = enabled ? accent : scheme.outlineVariant;
    final foreground = !enabled
        ? scheme.onSurfaceVariant
        : isOut
        ? scheme.onTertiary
        : scheme.onPrimary;
    final gradientColors = isOut
        ? [scheme.tertiary, scheme.primary]
        : [scheme.primary, scheme.secondary];

    return Semantics(
      button: true,
      label: label,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: haloColor.withValues(alpha: 0.12),
          border: Border.all(
            color: haloColor.withValues(alpha: 0.3),
            width: AppSize.border,
          ),
        ),
        child: SizedBox.square(
          dimension: AppSize.clockButton,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: enabled ? null : scheme.surfaceContainerHighest,
              gradient: enabled
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: gradientColors,
                    )
                  : null,
              border: enabled
                  ? null
                  : Border.all(
                      color: scheme.outlineVariant,
                      width: AppSize.border,
                    ),
              boxShadow: enabled
                  ? [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.32),
                        blurRadius: AppSpacing.lg,
                        offset: const Offset(0, AppSpacing.sm),
                      ),
                    ]
                  : null,
            ),
            child: Material(
              type: MaterialType.transparency,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: enabled ? onPressed : null,
                child: Center(
                  child: isLoading
                      ? CircularProgressIndicator(color: foreground)
                      : Padding(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                icon,
                                color: foreground,
                                size: AppSize.iconLg,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                label,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.title.copyWith(
                                  color: foreground,
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
