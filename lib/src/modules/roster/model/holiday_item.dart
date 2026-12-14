import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'holiday_item.g.dart';

/// A tenant public holiday inside the requested range.
@JsonSerializable()
class HolidayItem {
  String id;
  String date;
  String name;

  HolidayItem({required this.id, required this.date, required this.name});

  factory HolidayItem.fromJson(Map<String, dynamic> json) =>
      _$HolidayItemFromJson(json);

  Map<String, dynamic> toJson() => _$HolidayItemToJson(this);

  factory HolidayItem.fake() {
    final faker = Faker();
    return HolidayItem(
      id: faker.guid.guid(),
      date: '2026-12-25',
      name: faker.lorem.word(),
    );
  }
}
