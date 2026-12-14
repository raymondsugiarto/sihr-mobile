import 'package:dio/dio.dart';

extension ResponseExtension on Response<dynamic> {
  /// Throws a [DioException] for any non-2xx status, so the repository's
  /// `on DioException` branch handles it the same way as a transport failure.
  void validateResponse() {
    final status = statusCode ?? 0;
    if (status < 200 || status >= 300) {
      throw DioException.badResponse(
        statusCode: status,
        requestOptions: requestOptions,
        response: this,
      );
    }
  }
}
