import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'work_location_item.g.dart';

/// The geofence an attendance event was checked against.
@JsonSerializable()
class WorkLocationItem {
  String id;
  String code;
  String name;
  double latitude;
  double longitude;
  int radiusMeters;

  WorkLocationItem({
    required this.id,
    required this.code,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.radiusMeters,
  });

  factory WorkLocationItem.fromJson(Map<String, dynamic> json) =>
      _$WorkLocationItemFromJson(json);

  Map<String, dynamic> toJson() => _$WorkLocationItemToJson(this);

  factory WorkLocationItem.fake() {
    final faker = Faker();
    return WorkLocationItem(
      id: faker.guid.guid(),
      code: 'HQ',
      name: faker.address.city(),
      latitude: -6.2088,
      longitude: 106.8456,
      radiusMeters: 150,
    );
  }
}
