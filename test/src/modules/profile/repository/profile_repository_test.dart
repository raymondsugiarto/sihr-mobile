import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/modules/profile/model/password_change_req.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_update_req.dart';
import 'package:hr_mobile/src/modules/profile/repository/profile_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late ProfileRepository repository;
  final profile = ProfileRes.fake();

  setUp(() {
    dio = MockDio();
    repository = ProfileRepository(dio);
  });

  group('ProfileRepository', () {
    group('findByID', () {
      test(
        'given [token], when success [findByID], then returns the profile',
        () async {
          when(dio.get('/me/profile')).thenAnswer(
            (_) async => mockRawResponse(data: envelope(profile.toJson())),
          );

          final result = await repository.findByID();

          expect(result.data.employeeNumber, profile.employeeNumber);
          expect(result.data.manager?.name, profile.manager?.name);
        },
      );

      test(
        'given [token], when failed [findByID], then throws ApiErrorResponse',
        () async {
          when(dio.get('/me/profile')).thenThrow(mockDioError(statusCode: 403));

          expect(repository.findByID, throwsA(isA<ApiErrorResponse>()));
        },
      );
    });

    group('update', () {
      final req = ProfileUpdateReq.fake();

      test(
        'given [ProfileUpdateReq], when success [update], then returns the profile',
        () async {
          when(dio.patch('/me/profile', data: req.toJson())).thenAnswer(
            (_) async => mockRawResponse(data: envelope(profile.toJson())),
          );

          final result = await repository.update(req);

          expect(result.data.id, profile.id);
        },
      );

      test(
        'given [ProfileUpdateReq], when failed [update], then throws ApiErrorResponse',
        () async {
          when(
            dio.patch(any, data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 422));

          expect(
            () => repository.update(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('changePassword', () {
      final req = PasswordChangeReq.fake();

      test(
        'given [PasswordChangeReq], when success [changePassword], then completes',
        () async {
          when(
            dio.post('/auth/password/change', data: req.toJson()),
          ).thenAnswer((_) async => mockRawResponse(statusCode: 204));

          await repository.changePassword(req);

          verify(
            dio.post('/auth/password/change', data: req.toJson()),
          ).called(1);
        },
      );

      test(
        'given [PasswordChangeReq], when failed [changePassword], then throws ApiErrorResponse',
        () async {
          when(
            dio.post(any, data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 422));

          expect(
            () => repository.changePassword(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });
  });
}
