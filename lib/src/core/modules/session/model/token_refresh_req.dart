import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'token_refresh_req.g.dart';

/// `POST /auth/refresh` and `POST /auth/logout` body.
@JsonSerializable()
class TokenRefreshReq {
  String refreshToken;

  TokenRefreshReq({required this.refreshToken});

  factory TokenRefreshReq.fromJson(Map<String, dynamic> json) =>
      _$TokenRefreshReqFromJson(json);

  Map<String, dynamic> toJson() => _$TokenRefreshReqToJson(this);

  factory TokenRefreshReq.fake() =>
      TokenRefreshReq(refreshToken: Faker().guid.guid());
}
