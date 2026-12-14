import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/modules/location/service/location_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mock_position.dart';
import '../../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockLocationRepository repository;
  late LocationService service;

  setUp(() {
    repository = MockLocationRepository();
    service = LocationService(repository);
    when(repository.isServiceEnabled()).thenAnswer((_) async => true);
  });

  group('LocationService', () {
    test(
      'given [granted permission], when success [findCurrent], then returns the position',
      () async {
        final position = fakePosition();
        when(
          repository.findPermission(),
        ).thenAnswer((_) async => LocationPermission.whileInUse);
        when(repository.findCurrent()).thenAnswer((_) async => position);

        expect(await service.findCurrent(), position);
        verifyNever(repository.requestPermission());
      },
    );

    test(
      'given [denied then granted], when [findCurrent], then asks once and returns the position',
      () async {
        final position = fakePosition();
        when(
          repository.findPermission(),
        ).thenAnswer((_) async => LocationPermission.denied);
        when(
          repository.requestPermission(),
        ).thenAnswer((_) async => LocationPermission.always);
        when(repository.findCurrent()).thenAnswer((_) async => position);

        expect(await service.findCurrent(), position);
        verify(repository.requestPermission()).called(1);
      },
    );

    test(
      'given [service off], when failed [findCurrent], then throws locationServiceDisabled',
      () async {
        when(repository.isServiceEnabled()).thenAnswer((_) async => false);

        expect(
          service.findCurrent,
          throwsA(const AppError(AppErrorType.locationServiceDisabled)),
        );
      },
    );

    test(
      'given [denied forever], when failed [findCurrent], then throws locationPermissionDenied',
      () async {
        when(
          repository.findPermission(),
        ).thenAnswer((_) async => LocationPermission.deniedForever);

        expect(
          service.findCurrent,
          throwsA(const AppError(AppErrorType.locationPermissionDenied)),
        );
      },
    );

    test(
      'given [plugin failure], when failed [findCurrent], then throws AppError',
      () async {
        when(
          repository.findPermission(),
        ).thenAnswer((_) async => LocationPermission.whileInUse);
        when(repository.findCurrent()).thenThrow(Exception('timeout'));

        expect(service.findCurrent, throwsA(isA<AppError>()));
      },
    );
  });
}
