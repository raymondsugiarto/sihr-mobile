import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/core/modules/consent/enum/consent_kind.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_policy.dart';
import 'package:json_annotation/json_annotation.dart';

part 'consent_res.g.dart';

/// An accepted consent: `POST /consents` and items of `GET /consents/me`.
@JsonSerializable()
class ConsentRes extends AppCommonFields {
  String kind;
  String policyVersion;
  DateTime acceptedAt;

  ConsentRes({
    required this.kind,
    required this.policyVersion,
    required this.acceptedAt,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  ConsentKind? get consentKind => ConsentKind.fromValue(kind);

  factory ConsentRes.fromJson(Map<String, dynamic> json) =>
      _$ConsentResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ConsentResToJson(this);

  factory ConsentRes.fake() => ConsentRes(
    id: Faker().guid.guid(),
    kind: ConsentKind.location.value,
    policyVersion: locationPolicyVersion,
    acceptedAt: DateTime.utc(2026, 12, 1),
  );
}
