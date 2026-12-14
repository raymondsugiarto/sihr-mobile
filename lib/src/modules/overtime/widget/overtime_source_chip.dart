import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_status_chip.dart';
import 'package:hr_mobile/src/modules/overtime/enum/overtime_source.dart';

/// `Request` or `Claim` label of an overtime entry.
class OvertimeSourceChip extends StatelessWidget {
  const OvertimeSourceChip({super.key, required this.source});

  final OvertimeSource? source;

  @override
  Widget build(BuildContext context) {
    final value = source;
    if (value == null) {
      return const SizedBox.shrink();
    }
    return AppStatusChip(
      label: 'overtime.source.${value.value}'.tr(),
      tone: AppStatusTone.info,
    );
  }
}
