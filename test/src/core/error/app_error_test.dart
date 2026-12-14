import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_error_detail.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';

void main() {
  group('AppError', () {
    test(
      'given [AppErrorType], when [message], then returns its translation key',
      () {
        const error = AppError(AppErrorType.network);

        expect(error.type, AppErrorType.network);
        expect(error.response, isNull);
        expect(error.message, AppErrorType.network.message);
      },
    );

    test(
      'given [nested AppError], when [root], then unwraps to the innermost value',
      () {
        const error = AppError(AppError(AppError(AppErrorType.reasonRequired)));

        expect(error.root, AppErrorType.reasonRequired);
        expect(error.type, AppErrorType.reasonRequired);
        expect(error, const AppError(AppErrorType.reasonRequired));
        expect(error.hashCode, AppErrorType.reasonRequired.hashCode);
      },
    );

    test(
      'given [ApiErrorResponse], when [message], then returns the backend message',
      () {
        final response = ApiErrorResponse(
          code: 'CONFLICT',
          message: 'you already have a clock-in',
          errors: [],
          statusCode: 409,
        );
        final error = AppError(response);

        expect(error.response, response);
        expect(error.statusCode, 409);
        expect(error.type, isNull);
        expect(error.message, 'you already have a clock-in');
      },
    );

    test(
      'given [ApiErrorResponse] without message, when [message], then falls back to default',
      () {
        final error = AppError(
          ApiErrorResponse(
            code: 'X',
            message: '',
            errors: [ApiErrorDetail(message: 'm')],
          ),
        );

        expect(error.message, 'errors.default');
      },
    );

    test('given [String], when [message], then returns the string', () {
      expect(const AppError('boom').message, 'boom');
    });

    test(
      'given [unknown object], when [message], then returns the default key',
      () {
        expect(AppError(Exception('x')).message, AppErrorType.unknown.message);
        expect(const AppError('').message, AppErrorType.unknown.message);
      },
    );

    test('given [AppError], when [toString], then shows the root', () {
      expect(const AppError('boom').toString(), 'AppError(boom)');
    });
  });
}
