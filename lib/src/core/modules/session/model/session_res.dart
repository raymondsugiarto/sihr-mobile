import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/modules/session/model/tenant_item.dart';
import 'package:hr_mobile/src/core/modules/session/model/user_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'session_res.g.dart';

/// `POST /auth/login` response: tokens plus the user and tenant.
///
/// Also the shape stored locally for the active session.
@JsonSerializable(explicitToJson: true)
class SessionRes {
  String accessToken;
  String refreshToken;
  DateTime expiresAt;
  UserItem user;
  TenantItem tenant;

  SessionRes({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
    required this.user,
    required this.tenant,
  });

  factory SessionRes.fromJson(Map<String, dynamic> json) =>
      _$SessionResFromJson(json);

  Map<String, dynamic> toJson() => _$SessionResToJson(this);

  factory SessionRes.fake() {
    final faker = Faker();
    return SessionRes(
      accessToken: faker.guid.guid(),
      refreshToken: faker.guid.guid(),
      expiresAt: DateTime.utc(2030),
      user: UserItem.fake(),
      tenant: TenantItem.fake(),
    );
  }
}
