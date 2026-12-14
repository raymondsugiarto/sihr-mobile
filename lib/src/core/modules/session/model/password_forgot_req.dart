import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'password_forgot_req.g.dart';

/// `POST /auth/password/forgot` body.
@JsonSerializable()
class PasswordForgotReq {
  String companyCode;
  String email;

  PasswordForgotReq({required this.companyCode, required this.email});

  factory PasswordForgotReq.fromJson(Map<String, dynamic> json) =>
      _$PasswordForgotReqFromJson(json);

  Map<String, dynamic> toJson() => _$PasswordForgotReqToJson(this);

  factory PasswordForgotReq.fake() =>
      PasswordForgotReq(companyCode: 'ACME', email: Faker().internet.email());
}
