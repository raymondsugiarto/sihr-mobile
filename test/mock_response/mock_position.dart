import 'package:geolocator/geolocator.dart';

/// A device reading at Jakarta HQ.
Position fakePosition({bool isMocked = false}) => Position(
  latitude: -6.2088,
  longitude: 106.8456,
  timestamp: DateTime.utc(2026, 12),
  accuracy: 12,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 0,
  speedAccuracy: 0,
  isMocked: isMocked,
);
