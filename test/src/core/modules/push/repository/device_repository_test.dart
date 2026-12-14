import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_create_req.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_res.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_unregister_req.dart';
import 'package:hr_mobile/src/core/modules/push/repository/device_repository.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mock_raw_response.dart';
import '../../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late DeviceRepository repository;

  setUp(() {
    dio = MockDio();
    repository = DeviceRepository(dio);
  });

  group('DeviceRepository', () {
    group('create', () {
      final req = DeviceCreateReq.fake();

      test(
        'given [req], when success [create], then posts the token',
        () async {
          final device = DeviceRes.fake();
          when(dio.post('/devices', data: req.toJson())).thenAnswer(
            (_) async => mockRawResponse(data: envelope(device.toJson())),
          );

          expect((await repository.create(req)).data.id, device.id);
        },
      );

      test(
        'given [req], when failed [create], then throws ApiErrorResponse',
        () async {
          when(
            dio.post(any, data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 422));

          expect(
            () => repository.create(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('unregister', () {
      final req = DeviceUnregisterReq.fake();

      test('given [token], when success [unregister], then posts it', () async {
        when(dio.post('/devices/unregister', data: req.toJson())).thenAnswer(
          (_) async => mockRawResponse(data: envelope({'unregistered': true})),
        );

        await repository.unregister(req);

        verify(dio.post('/devices/unregister', data: req.toJson())).called(1);
      });

      test(
        'given [token], when failed [unregister], then throws ApiErrorResponse',
        () async {
          when(
            dio.post(any, data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 500));

          expect(
            () => repository.unregister(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });
  });
}
