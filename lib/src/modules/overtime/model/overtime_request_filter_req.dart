import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'overtime_request_filter_req.g.dart';

/// `GET /me/overtime-requests?status=&source=&startDate=&endDate=&page=&pageSize=`;
/// the dates select work dates.
@JsonSerializable(includeIfNull: false)
class OvertimeRequestFilterReq extends AppFilterDto {
  String? status;
  String? source;
  String? startDate;
  String? endDate;

  OvertimeRequestFilterReq({
    this.status,
    this.source,
    this.startDate,
    this.endDate,
    super.page,
    super.pageSize,
  });

  factory OvertimeRequestFilterReq.fromJson(Map<String, dynamic> json) =>
      _$OvertimeRequestFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OvertimeRequestFilterReqToJson(this);

  factory OvertimeRequestFilterReq.fake() => OvertimeRequestFilterReq(
    status: 'pending',
    source: 'request',
    startDate: '2026-11-01',
    endDate: '2026-11-30',
    page: 1,
    pageSize: 100,
  );
}
