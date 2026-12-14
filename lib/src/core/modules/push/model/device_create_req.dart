import 'package:json_annotation/json_annotation.dart';

part 'device_create_req.g.dart';

/// `POST /devices` body. `token` is 16-4096 characters.
@JsonSerializable(includeIfNull: false)
class DeviceCreateReq {
  String token;
  String platform;
  String? appVersion;

  DeviceCreateReq({
    required this.token,
    required this.platform,
    this.appVersion,
  });

  factory DeviceCreateReq.fromJson(Map<String, dynamic> json) =>
      _$DeviceCreateReqFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceCreateReqToJson(this);

  factory DeviceCreateReq.fake() =>
      DeviceCreateReq(token: 'fake-device-token-0123456789', platform: 'ios');
}
