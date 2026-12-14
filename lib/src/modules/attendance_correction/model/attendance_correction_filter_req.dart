import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attendance_correction_filter_req.g.dart';

/// `GET /me/attendance-corrections?page=&pageSize=&status=`.
@JsonSerializable(includeIfNull: false)
class AttendanceCorrectionFilterReq extends AppFilterDto {
  String? status;

  AttendanceCorrectionFilterReq({this.status, super.page, super.pageSize});

  factory AttendanceCorrectionFilterReq.fromJson(Map<String, dynamic> json) =>
      _$AttendanceCorrectionFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AttendanceCorrectionFilterReqToJson(this);

  factory AttendanceCorrectionFilterReq.fake() =>
      AttendanceCorrectionFilterReq(status: 'pending', page: 1, pageSize: 20);
}
