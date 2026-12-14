import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/config/api/auth_interceptor.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:mockito/mockito.dart';

import '../../../mock_response/mock_raw_response.dart';
import '../../../mock_response/mocks.mocks.dart';

class _RecordingRequestHandler extends RequestInterceptorHandler {
  RequestOptions? passed;

  @override
  void next(RequestOptions requestOptions) => passed = requestOptions;
}

class _RecordingErrorHandler extends ErrorInterceptorHandler {
  DioException? passed;
  Response<dynamic>? resolved;

  @override
  void next(DioException error) => passed = error;

  @override
  void resolve(Response<dynamic> response) => resolved = response;
}

void main() {
  late MockSessionService session;
  late MockDio retryDio;
  late AuthInterceptor interceptor;

  DioException unauthorized({bool retried = false}) {
    final options = RequestOptions(path: '/me/profile');
    if (retried) {
      options.extra[AuthInterceptor.retriedKey] = true;
    }
    return DioException.badResponse(
      statusCode: 401,
      requestOptions: options,
      response: Response<dynamic>(requestOptions: options, statusCode: 401),
    );
  }

  setUp(() {
    session = MockSessionService();
    retryDio = MockDio();
    interceptor = AuthInterceptor(session, retryDio);
  });

  group('AuthInterceptor', () {
    group('onRequest', () {
      test('given [token], when [onRequest], then adds the bearer header', () {
        when(session.accessToken).thenReturn('abc');
        final handler = _RecordingRequestHandler();

        interceptor.onRequest(RequestOptions(path: '/x'), handler);

        expect(handler.passed?.headers['Authorization'], 'Bearer abc');
      });

      test('given [no token], when [onRequest], then sends no header', () {
        when(session.accessToken).thenReturn(null);
        final handler = _RecordingRequestHandler();

        interceptor.onRequest(RequestOptions(path: '/x'), handler);

        expect(handler.passed?.headers.containsKey('Authorization'), isFalse);
      });
    });

    group('onError', () {
      test(
        'given [401 with session], when [onError], then refreshes and retries once',
        () async {
          when(session.isSignedIn).thenReturn(true);
          when(session.refresh()).thenAnswer((_) async => 'new-token');
          when(
            retryDio.fetch<dynamic>(any),
          ).thenAnswer((_) async => mockRawResponse(data: 'ok'));
          final handler = _RecordingErrorHandler();

          await interceptor.onError(unauthorized(), handler);

          expect(handler.resolved?.data, 'ok');
          final retried =
              verify(retryDio.fetch<dynamic>(captureAny)).captured.single
                  as RequestOptions;
          expect(retried.headers['Authorization'], 'Bearer new-token');
          expect(retried.extra[AuthInterceptor.retriedKey], isTrue);
        },
      );

      test(
        'given [already retried], when [onError], then passes the error on',
        () async {
          when(session.isSignedIn).thenReturn(true);
          final handler = _RecordingErrorHandler();
          final error = unauthorized(retried: true);

          await interceptor.onError(error, handler);

          expect(handler.passed, error);
          verifyNever(session.refresh());
        },
      );

      test(
        'given [non-401], when [onError], then passes the error on',
        () async {
          final handler = _RecordingErrorHandler();
          final error = mockDioError(statusCode: 500);

          await interceptor.onError(error, handler);

          expect(handler.passed, error);
        },
      );

      test(
        'given [refresh rejected], when [onError], then passes the original error on',
        () async {
          when(session.isSignedIn).thenReturn(true);
          when(
            session.refresh(),
          ).thenThrow(const AppError(AppErrorType.sessionExpired));
          final handler = _RecordingErrorHandler();
          final error = unauthorized();

          await interceptor.onError(error, handler);

          expect(handler.passed, error);
        },
      );

      test(
        'given [retry fails], when [onError], then passes the retry error on',
        () async {
          when(session.isSignedIn).thenReturn(true);
          when(session.refresh()).thenAnswer((_) async => 'new-token');
          final retryError = mockDioError(statusCode: 403);
          when(retryDio.fetch<dynamic>(any)).thenThrow(retryError);
          final handler = _RecordingErrorHandler();

          await interceptor.onError(unauthorized(), handler);

          expect(handler.passed, retryError);
        },
      );
    });
  });
}
