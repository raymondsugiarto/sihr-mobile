import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';

extension DioExceptionExtension on DioException {
  /// Converts a Dio failure into an [ApiErrorResponse] (backend envelope) or an
  /// [AppErrorType] for transport failures.
  Object handleDioException() {
    final data = response?.data;
    if (data is Map<String, dynamic> && data['code'] is String) {
      return ApiErrorResponse.fromJson(data)..statusCode = response?.statusCode;
    }
    switch (type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return AppErrorType.network;
      default:
        return AppErrorType.unknown;
    }
  }
}
