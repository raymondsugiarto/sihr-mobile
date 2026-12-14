import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/style/app_roundness.dart';
import 'package:hr_mobile/src/core/style/app_semantic_colors.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';

enum AppStatusTone { neutral, success, warning, danger, info }

/// Small rounded label for a status backed by [AppSemanticColors].
class AppStatusChip extends StatelessWidget {
  const AppStatusChip({
    super.key,
    required this.label,
    this.tone = AppStatusTone.neutral,
  });

  final String label;
  final AppStatusTone tone;

  @override
  Widget build(BuildContext context) {
    final semantic =
        Theme.of(context).extension<AppSemanticColors>() ??
        AppSemanticColors.light;
    final (Color bg, Color fg) = switch (tone) {
      AppStatusTone.success => (semantic.successBg, semantic.successFg),
      AppStatusTone.warning => (semantic.warningBg, semantic.warningFg),
      AppStatusTone.danger => (semantic.dangerBg, semantic.dangerFg),
      AppStatusTone.info => (semantic.infoBg, semantic.infoFg),
      AppStatusTone.neutral => (semantic.neutralBg, semantic.neutralFg),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRoundness.full),
      ),
      child: Text(
        label,
        style: AppTextStyle.caption.copyWith(
          color: fg,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
