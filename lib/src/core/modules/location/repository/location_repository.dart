import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';

/// Thin wrapper over the device location plugin so services can be tested.
@singleton
class LocationRepository {
  Future<bool> isServiceEnabled() => Geolocator.isLocationServiceEnabled();

  Future<LocationPermission> findPermission() => Geolocator.checkPermission();

  Future<LocationPermission> requestPermission() =>
      Geolocator.requestPermission();

  /// One high-accuracy reading. Location is read only when the user clocks in
  /// or out (PRD 3.7 privacy).
  Future<Position> findCurrent() => Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
      timeLimit: Duration(seconds: 20),
    ),
  );
}
