import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/modules/roster/enum/roster_assignment_type.dart';
import 'package:hr_mobile/src/modules/roster/model/shift_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'roster_assignment_res.g.dart';

/// What the employee works on one date.
@JsonSerializable(explicitToJson: true)
class RosterAssignmentRes extends AppCommonFields {
  String date;
  String type;
  ShiftItem? shift;
  DateTime? startsAt;
  DateTime? endsAt;
  String status;
  String note;

  RosterAssignmentRes({
    required this.date,
    required this.type,
    required this.shift,
    required this.startsAt,
    required this.endsAt,
    required this.status,
    required this.note,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  RosterAssignmentType? get assignmentType =>
      RosterAssignmentType.fromValue(type);

  factory RosterAssignmentRes.fromJson(Map<String, dynamic> json) =>
      _$RosterAssignmentResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RosterAssignmentResToJson(this);

  factory RosterAssignmentRes.fake() {
    final faker = Faker();
    return RosterAssignmentRes(
      id: faker.guid.guid(),
      date: '2026-11-30',
      type: RosterAssignmentType.shift.value,
      shift: ShiftItem.fake(),
      startsAt: DateTime.utc(2026, 11, 30, 1),
      endsAt: DateTime.utc(2026, 11, 30, 10),
      status: 'published',
      note: '',
      updatedAt: DateTime.utc(2026, 11, 29),
    );
  }
}
