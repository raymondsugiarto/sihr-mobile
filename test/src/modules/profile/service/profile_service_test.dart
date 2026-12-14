import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/profile/model/password_change_req.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_update_req.dart';
import 'package:hr_mobile/src/modules/profile/service/profile_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockProfileRepository repository;
  late ProfileService service;
  final profile = ProfileRes.fake();
  final updateReq = ProfileUpdateReq.fake();
  final passwordReq = PasswordChangeReq.fake();

  setUp(() {
    repository = MockProfileRepository();
    service = ProfileService(repository);
  });

  group('ProfileService', () {
    group('findByID', () {
      test(
        'given [token], when success [findByID], then unwraps data',
        () async {
          when(repository.findByID()).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => profile),
          );

          expect(await service.findByID(), profile);
        },
      );

      test(
        'given [token], when failed [findByID], then throws AppError',
        () async {
          when(repository.findByID()).thenThrow(Exception('500'));

          expect(service.findByID, throwsA(isA<AppError>()));
        },
      );
    });

    group('update', () {
      test(
        'given [ProfileUpdateReq], when success [update], then unwraps data',
        () async {
          when(repository.update(updateReq)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => profile),
          );

          expect(await service.update(updateReq), profile);
        },
      );

      test(
        'given [ProfileUpdateReq], when failed [update], then throws AppError',
        () async {
          when(repository.update(updateReq)).thenThrow(Exception('422'));

          expect(() => service.update(updateReq), throwsA(isA<AppError>()));
        },
      );
    });

    group('changePassword', () {
      test(
        'given [PasswordChangeReq], when success [changePassword], then completes',
        () async {
          when(repository.changePassword(passwordReq)).thenAnswer((_) async {});

          await service.changePassword(passwordReq);

          verify(repository.changePassword(passwordReq)).called(1);
        },
      );

      test(
        'given [PasswordChangeReq], when failed [changePassword], then throws AppError',
        () async {
          when(
            repository.changePassword(passwordReq),
          ).thenThrow(Exception('422'));

          expect(
            () => service.changePassword(passwordReq),
            throwsA(isA<AppError>()),
          );
        },
      );
    });
  });
}
