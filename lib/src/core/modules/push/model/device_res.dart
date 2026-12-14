import 'package:faker/faker.dart';
import 'package:hr_mobile/src/core/model/app_common_fields.dart';
import 'package:hr_mobile/src/core/modules/push/enum/device_platform.dart';
import 'package:json_annotation/json_annotation.dart';

part 'device_res.g.dart';

/// A registered push device: `POST /devices`.
@JsonSerializable()
class DeviceRes extends AppCommonFields {
  String platform;
  String? appVersion;
  DateTime? lastSeenAt;

  DeviceRes({
    required this.platform,
    this.appVersion,
    this.lastSeenAt,
    required super.id,
    super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.deletedBy,
  });

  DevicePlatform? get devicePlatform => DevicePlatform.fromValue(platform);

  factory DeviceRes.fromJson(Map<String, dynamic> json) =>
      _$DeviceResFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeviceResToJson(this);

  factory DeviceRes.fake() => DeviceRes(
    id: Faker().guid.guid(),
    platform: DevicePlatform.android.value,
    lastSeenAt: DateTime.utc(2026, 12, 1),
  );
}
