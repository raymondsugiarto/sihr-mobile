import 'package:hr_mobile/src/core/modules/consent/enum/consent_kind.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_policy.dart';
import 'package:json_annotation/json_annotation.dart';

part 'consent_create_req.g.dart';

/// `POST /consents` body.
@JsonSerializable()
class ConsentCreateReq {
  String kind;
  String policyVersion;

  ConsentCreateReq({required this.kind, required this.policyVersion});

  /// The location consent for the current policy version.
  factory ConsentCreateReq.location() => ConsentCreateReq(
    kind: ConsentKind.location.value,
    policyVersion: locationPolicyVersion,
  );

  factory ConsentCreateReq.fromJson(Map<String, dynamic> json) =>
      _$ConsentCreateReqFromJson(json);

  Map<String, dynamic> toJson() => _$ConsentCreateReqToJson(this);

  factory ConsentCreateReq.fake() => ConsentCreateReq.location();
}
