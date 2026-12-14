import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_update_req.g.dart';

/// `PATCH /me/profile`: the self-service fields (PRD FR-2.5).
@JsonSerializable(includeIfNull: false)
class ProfileUpdateReq {
  String? phone;
  String? address;

  ProfileUpdateReq({this.phone, this.address});

  factory ProfileUpdateReq.fromJson(Map<String, dynamic> json) =>
      _$ProfileUpdateReqFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileUpdateReqToJson(this);

  factory ProfileUpdateReq.fake() {
    final faker = Faker();
    return ProfileUpdateReq(
      phone: faker.phoneNumber.us(),
      address: faker.address.streetAddress(),
    );
  }
}
