import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/overtime/enum/overtime_source.dart';
import 'package:json_annotation/json_annotation.dart';

part 'overtime_request_res.g.dart';

/// An overtime request (PRD FR-6.1). `minutes` is the requested length,
/// `paidMinutes` what the rounding rule pays and `verifiedMinutes` what
/// attendance proved (claims only). The approver-only fields of the API
/// (`canDecide`, employee columns) are not read by the employee app.
@JsonSerializable()
class OvertimeRequestRes extends AppCommonFields {
  String source;
  String workDate;
  String startTime;
  String endTime;
  bool crossesMidnight;
  int minutes;
  int paidMinutes;
  int? verifiedMinutes;
  String reason;
  String status;
  DateTime? reviewedAt;
  String reviewNote;
  DateTime? cancelledAt;
  String cancelNote;
  bool canCancel;

  OvertimeRequestRes({
    required this.source,
    required this.workDate,
    required this.startTime,
    required this.endTime,
    required this.crossesMidnight,
    required this.minutes,
    required this.paidMinutes,
    required this.reason,
    required this.status,
    required this.reviewNote,
    required this.cancelNote,
    required this.canCancel,
    this.verifiedMinutes,
    this.reviewedAt,
    this.cancelledAt,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  ApprovalStatus? get approvalStatus => ApprovalStatus.fromValue(status);

  OvertimeSource? get overtimeSource => OvertimeSource.fromValue(source);

  factory OvertimeRequestRes.fromJson(Map<String, dynamic> json) =>
      _$OvertimeRequestResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OvertimeRequestResToJson(this);

  factory OvertimeRequestRes.fake() {
    final faker = Faker();
    return OvertimeRequestRes(
      id: faker.guid.guid(),
      source: OvertimeSource.request.value,
      workDate: '2026-11-20',
      startTime: '18:00',
      endTime: '20:10',
      crossesMidnight: false,
      minutes: 130,
      paidMinutes: 120,
      reason: faker.lorem.sentence(),
      status: ApprovalStatus.pending.value,
      reviewNote: '',
      cancelNote: '',
      canCancel: true,
      createdAt: DateTime.utc(2026, 11, 19),
      updatedAt: DateTime.utc(2026, 11, 19),
    );
  }
}
