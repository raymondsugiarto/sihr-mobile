import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/enum/approval_status.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_day_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_request_res.g.dart';

/// A leave request (PRD FR-5.3). `breakdown` is filled by the single read only.
@JsonSerializable(explicitToJson: true)
class LeaveRequestRes extends AppCommonFields {
  String leaveTypeId;
  String leaveTypeCode;
  String leaveTypeName;
  bool isPaid;
  String startDate;
  String endDate;
  bool startHalfDay;
  bool endHalfDay;
  double days;
  String reason;
  bool hasAttachment;
  String attachmentName;
  String status;
  DateTime? reviewedAt;
  String reviewNote;
  DateTime? cancelledAt;
  String cancelNote;
  @JsonKey(defaultValue: <LeaveDayItem>[])
  List<LeaveDayItem> breakdown;

  LeaveRequestRes({
    required this.leaveTypeId,
    required this.leaveTypeCode,
    required this.leaveTypeName,
    required this.isPaid,
    required this.startDate,
    required this.endDate,
    required this.startHalfDay,
    required this.endHalfDay,
    required this.days,
    required this.reason,
    required this.hasAttachment,
    required this.attachmentName,
    required this.status,
    required this.reviewNote,
    required this.cancelNote,
    required this.breakdown,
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

  factory LeaveRequestRes.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$LeaveRequestResToJson(this);

  factory LeaveRequestRes.fake() {
    final faker = Faker();
    return LeaveRequestRes(
      id: faker.guid.guid(),
      leaveTypeId: faker.guid.guid(),
      leaveTypeCode: 'ANNUAL',
      leaveTypeName: 'Annual leave',
      isPaid: true,
      startDate: '2026-11-10',
      endDate: '2026-11-11',
      startHalfDay: false,
      endHalfDay: false,
      days: 2,
      reason: faker.lorem.sentence(),
      hasAttachment: false,
      attachmentName: '',
      status: ApprovalStatus.pending.value,
      reviewNote: '',
      cancelNote: '',
      breakdown: [
        LeaveDayItem(date: '2026-11-10', units: 1),
        LeaveDayItem(date: '2026-11-11', units: 1),
      ],
      createdAt: DateTime.utc(2026, 11, 1),
      updatedAt: DateTime.utc(2026, 11, 1),
    );
  }
}
