import 'package:json_annotation/json_annotation.dart';

part 'device_unregister_req.g.dart';

/// `POST /devices/unregister` body.
@JsonSerializable()
class DeviceUnregisterReq {
  String token;

  DeviceUnregisterReq({required this.token});

  factory DeviceUnregisterReq.fromJson(Map<String, dynamic> json) =>
      _$DeviceUnregisterReqFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceUnregisterReqToJson(this);

  factory DeviceUnregisterReq.fake() =>
      DeviceUnregisterReq(token: 'fake-device-token-0123456789');
}
