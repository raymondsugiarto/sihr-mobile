import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_status_chip.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';

/// Approval status of an attendance event or correction request.
class ApprovalStatusChip extends StatelessWidget {
  const ApprovalStatusChip({super.key, required this.status});

  final ApprovalStatus? status;

  @override
  Widget build(BuildContext context) {
    final value = status;
    if (value == null) {
      return const SizedBox.shrink();
    }
    final tone = switch (value) {
      ApprovalStatus.approved => AppStatusTone.success,
      ApprovalStatus.pending => AppStatusTone.warning,
      ApprovalStatus.rejected => AppStatusTone.danger,
      ApprovalStatus.cancelled => AppStatusTone.neutral,
    };
    return AppStatusChip(label: 'approval.${value.value}'.tr(), tone: tone);
  }
}
