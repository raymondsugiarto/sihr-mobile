import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ref_item.g.dart';

/// A referenced record shown by name (department, position, manager, ...).
@JsonSerializable(includeIfNull: false)
class RefItem {
  String id;
  String? code;
  String name;

  RefItem({required this.id, this.code, required this.name});

  factory RefItem.fromJson(Map<String, dynamic> json) =>
      _$RefItemFromJson(json);

  Map<String, dynamic> toJson() => _$RefItemToJson(this);

  factory RefItem.fake() {
    final faker = Faker();
    return RefItem(
      id: faker.guid.guid(),
      code: faker.lorem.word().toUpperCase(),
      name: faker.lorem.word(),
    );
  }
}
