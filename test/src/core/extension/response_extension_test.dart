import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';

import '../../../mock_response/mock_raw_response.dart';

void main() {
  group('ResponseExtension', () {
    test('given [2xx], when [validateResponse], then does not throw', () {
      expect(
        () => mockRawResponse(statusCode: 201).validateResponse(),
        returnsNormally,
      );
    });

    test('given [4xx], when [validateResponse], then throws DioException', () {
      expect(
        () => mockRawResponse(statusCode: 404).validateResponse(),
        throwsA(isA<DioException>()),
      );
    });

    test(
      'given [no status], when [validateResponse], then throws DioException',
      () {
        final response = Response<dynamic>(requestOptions: RequestOptions());

        expect(response.validateResponse, throwsA(isA<DioException>()));
      },
    );
  });
}
