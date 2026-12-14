import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_status_chip.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_day_status.dart';

/// Computed day status (present, absent, pending approval, ...).
class AttendanceDayStatusChip extends StatelessWidget {
  const AttendanceDayStatusChip({super.key, required this.status});

  final AttendanceDayStatus? status;

  @override
  Widget build(BuildContext context) {
    final value = status;
    if (value == null) {
      return const SizedBox.shrink();
    }
    final tone = switch (value) {
      AttendanceDayStatus.present => AppStatusTone.success,
      AttendanceDayStatus.absent => AppStatusTone.danger,
      AttendanceDayStatus.pendingApproval => AppStatusTone.warning,
      AttendanceDayStatus.scheduled => AppStatusTone.info,
      AttendanceDayStatus.onLeave => AppStatusTone.info,
      AttendanceDayStatus.dayOff ||
      AttendanceDayStatus.holiday ||
      AttendanceDayStatus.noSchedule => AppStatusTone.neutral,
    };
    return AppStatusChip(
      label: 'attendance.status.${value.value}'.tr(),
      tone: tone,
    );
  }
}
