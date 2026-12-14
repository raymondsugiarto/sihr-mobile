import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'shift_item.g.dart';

/// The shift attached to a roster assignment.
@JsonSerializable()
class ShiftItem {
  String id;
  String code;
  String name;
  String startTime;
  String endTime;
  int breakMinutes;
  String color;
  bool crossesMidnight;

  ShiftItem({
    required this.id,
    required this.code,
    required this.name,
    required this.startTime,
    required this.endTime,
    required this.breakMinutes,
    required this.color,
    required this.crossesMidnight,
  });

  factory ShiftItem.fromJson(Map<String, dynamic> json) =>
      _$ShiftItemFromJson(json);

  Map<String, dynamic> toJson() => _$ShiftItemToJson(this);

  factory ShiftItem.fake() {
    final faker = Faker();
    return ShiftItem(
      id: faker.guid.guid(),
      code: 'MORNING',
      name: faker.lorem.word(),
      startTime: '08:00',
      endTime: '17:00',
      breakMinutes: 60,
      color: '#2563EB',
      crossesMidnight: false,
    );
  }
}
