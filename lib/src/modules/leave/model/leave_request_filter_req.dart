import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_request_filter_req.g.dart';

/// `GET /me/leave-requests?status=&startDate=&endDate=&page=&pageSize=`;
/// the dates select requests overlapping that range.
@JsonSerializable(includeIfNull: false)
class LeaveRequestFilterReq extends AppFilterDto {
  String? status;
  String? startDate;
  String? endDate;

  LeaveRequestFilterReq({
    this.status,
    this.startDate,
    this.endDate,
    super.page,
    super.pageSize,
  });

  factory LeaveRequestFilterReq.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$LeaveRequestFilterReqToJson(this);

  factory LeaveRequestFilterReq.fake() => LeaveRequestFilterReq(
    status: 'pending',
    startDate: '2026-11-01',
    endDate: '2026-11-30',
    page: 1,
    pageSize: 100,
  );
}
