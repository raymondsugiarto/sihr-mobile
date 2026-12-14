import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'clock_req.g.dart';

/// `POST /attendance/clock-in` and `/attendance/clock-out` body.
/// The server re-checks the geofence (PRD 5); these are raw readings.
@JsonSerializable(includeIfNull: false)
class ClockReq {
  double latitude;
  double longitude;
  double accuracyMeters;
  String? deviceId;
  bool isMockLocation;
  String? reason;
  String source;

  ClockReq({
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    this.deviceId,
    required this.isMockLocation,
    this.reason,
    this.source = 'mobile',
  });

  factory ClockReq.fromJson(Map<String, dynamic> json) =>
      _$ClockReqFromJson(json);

  Map<String, dynamic> toJson() => _$ClockReqToJson(this);

  factory ClockReq.fake() {
    final faker = Faker();
    return ClockReq(
      latitude: -6.2088,
      longitude: 106.8456,
      accuracyMeters: faker.randomGenerator.decimal(scale: 50),
      deviceId: faker.guid.guid(),
      isMockLocation: false,
      reason: faker.lorem.sentence(),
    );
  }
}
