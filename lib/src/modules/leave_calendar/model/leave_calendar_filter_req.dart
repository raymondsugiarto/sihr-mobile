import 'package:json_annotation/json_annotation.dart';

part 'leave_calendar_filter_req.g.dart';

/// `GET /leave-calendar?startDate=&endDate=` (an employee sees only own leave).
@JsonSerializable()
class LeaveCalendarFilterReq {
  String startDate;
  String endDate;

  LeaveCalendarFilterReq({required this.startDate, required this.endDate});

  factory LeaveCalendarFilterReq.fromJson(Map<String, dynamic> json) =>
      _$LeaveCalendarFilterReqFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveCalendarFilterReqToJson(this);

  factory LeaveCalendarFilterReq.fake() =>
      LeaveCalendarFilterReq(startDate: '2026-11-01', endDate: '2026-11-30');
}
