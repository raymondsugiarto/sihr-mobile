import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_entry_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_calendar_day_item.g.dart';

/// The leave on one date; only dates with leave are listed by the API.
@JsonSerializable(explicitToJson: true)
class LeaveCalendarDayItem {
  String date;
  @JsonKey(defaultValue: <LeaveCalendarEntryItem>[])
  List<LeaveCalendarEntryItem> entries;

  LeaveCalendarDayItem({required this.date, required this.entries});

  factory LeaveCalendarDayItem.fromJson(Map<String, dynamic> json) =>
      _$LeaveCalendarDayItemFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveCalendarDayItemToJson(this);

  factory LeaveCalendarDayItem.fake() => LeaveCalendarDayItem(
    date: '2026-11-10',
    entries: [LeaveCalendarEntryItem.fake()],
  );
}
