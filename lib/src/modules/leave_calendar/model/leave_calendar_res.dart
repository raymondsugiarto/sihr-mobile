import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_day_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_calendar_res.g.dart';

/// `GET /leave-calendar` payload.
@JsonSerializable(explicitToJson: true)
class LeaveCalendarRes {
  String startDate;
  String endDate;
  @JsonKey(defaultValue: <LeaveCalendarDayItem>[])
  List<LeaveCalendarDayItem> days;

  LeaveCalendarRes({
    required this.startDate,
    required this.endDate,
    required this.days,
  });

  factory LeaveCalendarRes.fromJson(Map<String, dynamic> json) =>
      _$LeaveCalendarResFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveCalendarResToJson(this);

  factory LeaveCalendarRes.fake() => LeaveCalendarRes(
    startDate: '2026-11-01',
    endDate: '2026-11-30',
    days: [LeaveCalendarDayItem.fake()],
  );
}
