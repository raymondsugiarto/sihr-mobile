import 'package:hr_mobile/src/core/model/app_filter_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attendance_day_filter_req.g.dart';

/// `GET /me/attendance-days?startDate=&endDate=` (dates `yyyy-MM-dd`).
@JsonSerializable(includeIfNull: false)
class AttendanceDayFilterReq extends AppFilterDto {
  String startDate;
  String endDate;

  AttendanceDayFilterReq({
    required this.startDate,
    required this.endDate,
    super.page,
    super.pageSize,
  });

  factory AttendanceDayFilterReq.fromJson(Map<String, dynamic> json) =>
      _$AttendanceDayFilterReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AttendanceDayFilterReqToJson(this);

  factory AttendanceDayFilterReq.fake() =>
      AttendanceDayFilterReq(startDate: '2026-11-01', endDate: '2026-11-30');
}
