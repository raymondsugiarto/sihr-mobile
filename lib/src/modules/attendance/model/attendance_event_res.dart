import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_event_type.dart';
import 'package:hr_mobile/src/modules/attendance/model/work_location_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attendance_event_res.g.dart';

/// One clock-in or clock-out.
@JsonSerializable(explicitToJson: true)
class AttendanceEventRes extends AppCommonFields {
  String employeeId;
  String eventType;
  String workDate;
  DateTime occurredAt;
  bool isOffline;
  double? distanceMeters;
  bool inRange;
  WorkLocationItem? workLocation;
  @JsonKey(defaultValue: <String>[])
  List<String> flags;
  String reason;
  String status;
  String reviewNote;

  AttendanceEventRes({
    required this.employeeId,
    required this.eventType,
    required this.workDate,
    required this.occurredAt,
    required this.isOffline,
    required this.distanceMeters,
    required this.inRange,
    required this.workLocation,
    required this.flags,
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

  factory AttendanceEventRes.fromJson(Map<String, dynamic> json) =>
      _$AttendanceEventResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AttendanceEventResToJson(this);

  factory AttendanceEventRes.fake() {
    final faker = Faker();
    return AttendanceEventRes(
      id: faker.guid.guid(),
      employeeId: faker.guid.guid(),
      eventType: AttendanceEventType.clockIn.value,
      workDate: '2026-11-30',
      occurredAt: DateTime.utc(2026, 11, 30, 1, 2),
      isOffline: false,
      distanceMeters: 12,
      inRange: true,
      workLocation: WorkLocationItem.fake(),
      flags: const [],
      reason: '',
      status: ApprovalStatus.approved.value,
      reviewNote: '',
      createdAt: DateTime.utc(2026, 11, 30, 1, 2),
    );
  }
}
