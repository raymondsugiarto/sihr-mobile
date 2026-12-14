import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_type_filter_req.g.dart';

/// `GET /leave-types?activeOnly=&page=&pageSize=`.
@JsonSerializable(includeIfNull: false)
class LeaveTypeFilterReq extends AppFilterDto {
  bool? activeOnly;

  LeaveTypeFilterReq({this.activeOnly, super.page, super.pageSize});

  factory LeaveTypeFilterReq.fromJson(Map<String, dynamic> json) =>
      _$LeaveTypeFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$LeaveTypeFilterReqToJson(this);

  factory LeaveTypeFilterReq.fake() =>
      LeaveTypeFilterReq(activeOnly: true, page: 1, pageSize: 100);
}
