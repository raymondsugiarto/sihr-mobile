import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';

enum AppButtonVariant { filled, outlined, text }

/// Primary action button. Disabled and shows a spinner while [isLoading]
/// (MO-UI-006).
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.variant = AppButtonVariant.filled,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final AppButtonVariant variant;

  @override
  Widget build(BuildContext context) {
    final onTap = isLoading ? null : onPressed;
    final child = isLoading
        ? const SizedBox.square(
            dimension: AppSize.iconSm,
            child: CircularProgressIndicator(
              strokeWidth: AppSize.progressStroke,
            ),
          )
        : Text(label);
    final leading = icon == null || isLoading ? null : Icon(icon);
    switch (variant) {
      case AppButtonVariant.filled:
        return leading == null
            ? FilledButton(onPressed: onTap, child: child)
            : FilledButton.icon(onPressed: onTap, icon: leading, label: child);
      case AppButtonVariant.outlined:
        return leading == null
            ? OutlinedButton(onPressed: onTap, child: child)
            : OutlinedButton.icon(
                onPressed: onTap,
                icon: leading,
                label: child,
              );
      case AppButtonVariant.text:
        return leading == null
            ? TextButton(onPressed: onTap, child: child)
            : TextButton.icon(onPressed: onTap, icon: leading, label: child);
    }
  }
}
