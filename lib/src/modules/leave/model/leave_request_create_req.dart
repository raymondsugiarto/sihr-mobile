import 'package:faker/faker.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_request_create_req.g.dart';

/// `POST /leave-requests` body: JSON, or multipart/form-data when an
/// [attachment] is present.
@JsonSerializable()
class LeaveRequestCreateReq {
  String leaveTypeId;
  String startDate;
  String endDate;
  bool startHalfDay;
  bool endHalfDay;
  String reason;
  @JsonKey(includeFromJson: false, includeToJson: false)
  LeaveAttachmentDto? attachment;

  LeaveRequestCreateReq({
    required this.leaveTypeId,
    required this.startDate,
    required this.endDate,
    required this.startHalfDay,
    required this.endHalfDay,
    required this.reason,
    this.attachment,
  });

  factory LeaveRequestCreateReq.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestCreateReqFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveRequestCreateReqToJson(this);

  factory LeaveRequestCreateReq.fake() => LeaveRequestCreateReq(
    leaveTypeId: Faker().guid.guid(),
    startDate: '2026-11-10',
    endDate: '2026-11-11',
    startHalfDay: false,
    endHalfDay: false,
    reason: Faker().lorem.sentence(),
  );
}
