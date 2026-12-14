import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'session_create_req.g.dart';

/// `POST /auth/login` body: company code + email + password (PRD 3.9).
@JsonSerializable(includeIfNull: false)
class SessionCreateReq {
  String companyCode;
  String email;
  String password;
  String? deviceId;

  SessionCreateReq({
    required this.companyCode,
    required this.email,
    required this.password,
    this.deviceId,
  });

  factory SessionCreateReq.fromJson(Map<String, dynamic> json) =>
      _$SessionCreateReqFromJson(json);

  Map<String, dynamic> toJson() => _$SessionCreateReqToJson(this);

  factory SessionCreateReq.fake() {
    final faker = Faker();
    return SessionCreateReq(
      companyCode: 'ACME',
      email: faker.internet.email(),
      password: faker.internet.password(),
      deviceId: faker.guid.guid(),
    );
  }
}
