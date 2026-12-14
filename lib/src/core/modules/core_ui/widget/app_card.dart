import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';

/// Bordered surface for grouped content.
class AppCard extends StatelessWidget {
  const AppCard({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRoundness.lg),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: child,
        ),
      ),
    );
  }
}
