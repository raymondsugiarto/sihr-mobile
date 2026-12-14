import 'package:hr_mobile/src/modules/attendance/enum/attendance_event_type.dart';

/// Route payload that pre-fills the correction form (never sent to the API).
class AttendanceCorrectionDraftDto {
  const AttendanceCorrectionDraftDto({required this.date, this.eventType});

  final DateTime date;
  final AttendanceEventType? eventType;
}
