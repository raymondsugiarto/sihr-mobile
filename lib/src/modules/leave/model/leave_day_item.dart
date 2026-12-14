import 'package:json_annotation/json_annotation.dart';

part 'leave_day_item.g.dart';

/// One counted working day of a request (`units` 1 or 0.5).
@JsonSerializable()
class LeaveDayItem {
  String date;
  double units;

  LeaveDayItem({required this.date, required this.units});

  factory LeaveDayItem.fromJson(Map<String, dynamic> json) =>
      _$LeaveDayItemFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveDayItemToJson(this);

  factory LeaveDayItem.fake() => LeaveDayItem(date: '2026-11-10', units: 1);
}
