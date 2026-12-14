import 'package:faker/faker.dart';
import 'package:hr_mobile/src/enum/user_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_item.g.dart';

/// The signed-in tenant user.
@JsonSerializable()
class UserItem {
  String id;
  String? employeeId;
  String email;
  String fullName;
  String role;
  String status;

  UserItem({
    required this.id,
    required this.employeeId,
    required this.email,
    required this.fullName,
    required this.role,
    required this.status,
  });

  UserRole? get userRole => UserRole.fromValue(role);

  factory UserItem.fromJson(Map<String, dynamic> json) =>
      _$UserItemFromJson(json);

  Map<String, dynamic> toJson() => _$UserItemToJson(this);

  factory UserItem.fake() {
    final faker = Faker();
    return UserItem(
      id: faker.guid.guid(),
      employeeId: faker.guid.guid(),
      email: faker.internet.email(),
      fullName: faker.person.name(),
      role: UserRole.employee.value,
      status: 'active',
    );
  }
}
