import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_calendar_entry_item.g.dart';

/// One leave request on one calendar date.
@JsonSerializable()
class LeaveCalendarEntryItem {
  String requestId;
  String leaveTypeId;
  String leaveTypeCode;
  String leaveTypeName;
  String status;
  double units;

  LeaveCalendarEntryItem({
    required this.requestId,
    required this.leaveTypeId,
    required this.leaveTypeCode,
    required this.leaveTypeName,
    required this.status,
    required this.units,
  });

  factory LeaveCalendarEntryItem.fromJson(Map<String, dynamic> json) =>
      _$LeaveCalendarEntryItemFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveCalendarEntryItemToJson(this);

  factory LeaveCalendarEntryItem.fake() {
    final faker = Faker();
    return LeaveCalendarEntryItem(
      requestId: faker.guid.guid(),
      leaveTypeId: faker.guid.guid(),
      leaveTypeCode: 'ANNUAL',
      leaveTypeName: 'Annual leave',
      status: 'approved',
      units: 1,
    );
  }
}
