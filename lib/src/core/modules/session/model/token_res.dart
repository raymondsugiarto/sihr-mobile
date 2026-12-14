import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'token_res.g.dart';

/// `POST /auth/refresh` response.
@JsonSerializable()
class TokenRes {
  String accessToken;
  String refreshToken;
  DateTime expiresAt;

  TokenRes({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
  });

  factory TokenRes.fromJson(Map<String, dynamic> json) =>
      _$TokenResFromJson(json);

  Map<String, dynamic> toJson() => _$TokenResToJson(this);

  factory TokenRes.fake() {
    final faker = Faker();
    return TokenRes(
      accessToken: faker.guid.guid(),
      refreshToken: faker.guid.guid(),
      expiresAt: DateTime.utc(2030),
    );
  }
}
