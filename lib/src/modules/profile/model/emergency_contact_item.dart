import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'emergency_contact_item.g.dart';

@JsonSerializable()
class EmergencyContactItem {
  String name;
  String phone;
  String relation;

  EmergencyContactItem({
    required this.name,
    required this.phone,
    required this.relation,
  });

  factory EmergencyContactItem.fromJson(Map<String, dynamic> json) =>
      _$EmergencyContactItemFromJson(json);

  Map<String, dynamic> toJson() => _$EmergencyContactItemToJson(this);

  factory EmergencyContactItem.fake() {
    final faker = Faker();
    return EmergencyContactItem(
      name: faker.person.name(),
      phone: faker.phoneNumber.us(),
      relation: 'spouse',
    );
  }
}
