import 'package:hr_mobile/src/entity/pagination_meta.dart';
import 'package:hr_mobile/src/modules/roster/model/holiday_item.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_assignment_res.dart';
import 'package:json_annotation/json_annotation.dart';

part 'roster_res.g.dart';

/// `GET /me/roster`: assignments plus the holidays in the range.
@JsonSerializable(explicitToJson: true)
class RosterRes {
  List<RosterAssignmentRes> items;
  PaginationMeta pagination;
  @JsonKey(defaultValue: <HolidayItem>[])
  List<HolidayItem> holidays;
  String timezone;

  RosterRes({
    required this.items,
    required this.pagination,
    required this.holidays,
    required this.timezone,
  });

  /// The assignment on [date] (`yyyy-MM-dd`), if any.
  RosterAssignmentRes? assignmentOn(String date) {
    for (final item in items) {
      if (item.date == date) {
        return item;
      }
    }
    return null;
  }

  /// The holiday on [date] (`yyyy-MM-dd`), if any.
  HolidayItem? holidayOn(String date) {
    for (final item in holidays) {
      if (item.date == date) {
        return item;
      }
    }
    return null;
  }

  factory RosterRes.fromJson(Map<String, dynamic> json) =>
      _$RosterResFromJson(json);

  Map<String, dynamic> toJson() => _$RosterResToJson(this);

  factory RosterRes.fake() => RosterRes(
    items: [RosterAssignmentRes.fake()],
    pagination: PaginationMeta.fake(),
    holidays: [HolidayItem.fake()],
    timezone: 'Asia/Jakarta',
  );
}
