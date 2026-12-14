import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/session/model/password_forgot_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:hr_mobile/src/core/modules/session/model/token_refresh_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/token_res.dart';
import 'package:hr_mobile/src/core/modules/session/repository/session_repository.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mock_raw_response.dart';
import '../../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late SessionRepository repository;

  setUp(() {
    dio = MockDio();
    repository = SessionRepository(dio);
  });

  group('SessionRepository', () {
    group('create', () {
      final req = SessionCreateReq.fake();
      final session = SessionRes.fake();

      test(
        'given [SessionCreateReq], when success [create], then returns the session',
        () async {
          when(dio.post('/auth/login', data: req.toJson())).thenAnswer(
            (_) async => mockRawResponse(data: envelope(session.toJson())),
          );

          final result = await repository.create(req);

          expect(result.data.accessToken, session.accessToken);
          expect(result.data.user.email, session.user.email);
        },
      );

      test(
        'given [SessionCreateReq], when failed [create], then throws ApiErrorResponse',
        () async {
          when(
            dio.post('/auth/login', data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 401));

          expect(
            () => repository.create(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('refresh', () {
      final req = TokenRefreshReq.fake();
      final token = TokenRes.fake();

      test(
        'given [TokenRefreshReq], when success [refresh], then returns new tokens',
        () async {
          when(dio.post('/auth/refresh', data: req.toJson())).thenAnswer(
            (_) async => mockRawResponse(data: envelope(token.toJson())),
          );

          final result = await repository.refresh(req);

          expect(result.data.refreshToken, token.refreshToken);
        },
      );

      test(
        'given [TokenRefreshReq], when failed [refresh], then throws ApiErrorResponse',
        () async {
          when(
            dio.post('/auth/refresh', data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 401));

          expect(
            () => repository.refresh(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('delete', () {
      final req = TokenRefreshReq.fake();

      test(
        'given [TokenRefreshReq], when success [delete], then completes',
        () async {
          when(
            dio.post('/auth/logout', data: req.toJson()),
          ).thenAnswer((_) async => mockRawResponse(statusCode: 204));

          await repository.delete(req);

          verify(dio.post('/auth/logout', data: req.toJson())).called(1);
        },
      );

      test(
        'given [TokenRefreshReq], when failed [delete], then throws ApiErrorResponse',
        () async {
          when(
            dio.post('/auth/logout', data: anyNamed('data')),
          ).thenThrow(mockDioError());

          expect(
            () => repository.delete(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('forgotPassword', () {
      final req = PasswordForgotReq.fake();

      test(
        'given [PasswordForgotReq], when success [forgotPassword], then completes',
        () async {
          when(
            dio.post('/auth/password/forgot', data: req.toJson()),
          ).thenAnswer((_) async => mockRawResponse(statusCode: 204));

          await repository.forgotPassword(req);

          verify(
            dio.post('/auth/password/forgot', data: req.toJson()),
          ).called(1);
        },
      );

      test(
        'given [PasswordForgotReq], when failed [forgotPassword], then throws ApiErrorResponse',
        () async {
          when(
            dio.post('/auth/password/forgot', data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 429));

          expect(
            () => repository.forgotPassword(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });
  });
}
