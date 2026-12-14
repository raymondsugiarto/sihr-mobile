import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';

import '../../../mock_response/mock_raw_response.dart';

void main() {
  group('DioExceptionExtension', () {
    test(
      'given [backend envelope], when [handleDioException], then returns ApiErrorResponse',
      () {
        final result = mockDioError(statusCode: 422).handleDioException();

        expect(result, isA<ApiErrorResponse>());
        expect((result as ApiErrorResponse).statusCode, 422);
        expect(result.hasField(result.errors.first.field!), isTrue);
        expect(result.hasField('nope'), isFalse);
      },
    );

    for (final type in [
      DioExceptionType.connectionTimeout,
      DioExceptionType.sendTimeout,
      DioExceptionType.receiveTimeout,
      DioExceptionType.connectionError,
    ]) {
      test(
        'given [$type], when [handleDioException], then returns network',
        () {
          final error = DioException(
            requestOptions: RequestOptions(),
            type: type,
          );

          expect(error.handleDioException(), AppErrorType.network);
        },
      );
    }

    test(
      'given [non-envelope body], when [handleDioException], then returns unknown',
      () {
        final error = DioException.badResponse(
          statusCode: 500,
          requestOptions: RequestOptions(),
          response: mockRawResponse(statusCode: 500, data: 'oops'),
        );

        expect(error.handleDioException(), AppErrorType.unknown);
      },
    );
  });
}
