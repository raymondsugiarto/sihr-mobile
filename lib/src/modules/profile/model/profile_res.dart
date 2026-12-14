import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/modules/profile/model/emergency_contact_item.dart';
import 'package:hr_mobile/src/modules/profile/model/ref_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_res.g.dart';

/// `GET /me/profile`: the signed-in employee.
@JsonSerializable(explicitToJson: true)
class ProfileRes extends AppCommonFields {
  String employeeNumber;
  String fullName;
  String email;
  String phone;
  String gender;
  String? birthDate;
  String address;
  EmergencyContactItem emergencyContact;
  String? joinDate;
  String employmentType;
  String status;
  RefItem? department;
  RefItem? position;
  RefItem? manager;
  @JsonKey(defaultValue: <RefItem>[])
  List<RefItem> workLocations;

  ProfileRes({
    required this.employeeNumber,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.gender,
    required this.birthDate,
    required this.address,
    required this.emergencyContact,
    required this.joinDate,
    required this.employmentType,
    required this.status,
    required this.department,
    required this.position,
    required this.manager,
    required this.workLocations,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  factory ProfileRes.fromJson(Map<String, dynamic> json) =>
      _$ProfileResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProfileResToJson(this);

  factory ProfileRes.fake() {
    final faker = Faker();
    return ProfileRes(
      id: faker.guid.guid(),
      employeeNumber: 'EMP-0003',
      fullName: faker.person.name(),
      email: faker.internet.email(),
      phone: faker.phoneNumber.us(),
      gender: 'female',
      birthDate: '1996-02-21',
      address: faker.address.streetAddress(),
      emergencyContact: EmergencyContactItem.fake(),
      joinDate: '2023-06-15',
      employmentType: 'permanent',
      status: 'active',
      department: RefItem.fake(),
      position: RefItem.fake(),
      manager: RefItem.fake(),
      workLocations: [RefItem.fake()],
    );
  }
}
