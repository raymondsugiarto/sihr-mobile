import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'password_change_req.g.dart';

/// `POST /auth/password/change` body.
@JsonSerializable()
class PasswordChangeReq {
  String currentPassword;
  String newPassword;

  PasswordChangeReq({required this.currentPassword, required this.newPassword});

  factory PasswordChangeReq.fromJson(Map<String, dynamic> json) =>
      _$PasswordChangeReqFromJson(json);

  Map<String, dynamic> toJson() => _$PasswordChangeReqToJson(this);

  factory PasswordChangeReq.fake() {
    final faker = Faker();
    return PasswordChangeReq(
      currentPassword: faker.internet.password(),
      newPassword: faker.internet.password(),
    );
  }
}
