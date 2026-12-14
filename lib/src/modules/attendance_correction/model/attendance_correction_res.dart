import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_event_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attendance_correction_res.g.dart';

/// A "forgot to clock" request (PRD FR-3.8).
@JsonSerializable()
class AttendanceCorrectionRes extends AppCommonFields {
  String employeeId;
  String workDate;
  String eventType;
  DateTime requestedAt;
  String reason;
  String status;
  String reviewNote;

  AttendanceCorrectionRes({
    required this.employeeId,
    required this.workDate,
    required this.eventType,
    required this.requestedAt,
    required this.reason,
    required this.status,
    required this.reviewNote,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  AttendanceEventType? get type => AttendanceEventType.fromValue(eventType);

  ApprovalStatus? get approvalStatus => ApprovalStatus.fromValue(status);

  factory AttendanceCorrectionRes.fromJson(Map<String, dynamic> json) =>
      _$AttendanceCorrectionResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AttendanceCorrectionResToJson(this);

  factory AttendanceCorrectionRes.fake() {
    final faker = Faker();
    return AttendanceCorrectionRes(
      id: faker.guid.guid(),
      employeeId: faker.guid.guid(),
      workDate: '2026-11-27',
      eventType: AttendanceEventType.clockOut.value,
      requestedAt: DateTime.utc(2026, 11, 27, 10, 5),
      reason: faker.lorem.sentence(),
      status: ApprovalStatus.pending.value,
      reviewNote: '',
      createdAt: DateTime.utc(2026, 11, 28),
    );
  }
}
