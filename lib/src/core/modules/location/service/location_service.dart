import 'package:geolocator/geolocator.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/modules/location/repository/location_repository.dart';
import 'package:injectable/injectable.dart';

/// Reads the current position after checking the service and permission.
@singleton
class LocationService {
  LocationService(this.repository);

  final LocationRepository repository;

  Future<Position> findCurrent() async {
    try {
      if (!await repository.isServiceEnabled()) {
        throw AppErrorType.locationServiceDisabled;
      }
      var permission = await repository.findPermission();
      if (permission == LocationPermission.denied) {
        permission = await repository.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever ||
          permission == LocationPermission.unableToDetermine) {
        throw AppErrorType.locationPermissionDenied;
      }
      return await repository.findCurrent();
    } catch (error) {
      throw AppError(error);
    }
  }
}
