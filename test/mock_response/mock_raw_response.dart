import 'package:dio/dio.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';

/// A raw Dio response as the HR API would send it.
Response<dynamic> mockRawResponse({
  int statusCode = 200,
  Object? data,
  String path = '/',
}) {
  return Response<dynamic>(
    requestOptions: RequestOptions(path: path),
    statusCode: statusCode,
    data: data,
  );
}

/// A Dio failure carrying the backend error envelope.
DioException mockDioError({
  int statusCode = 400,
  ApiErrorResponse? body,
  String path = '/',
}) {
  final error = body ?? ApiErrorResponse.fake();
  return DioException.badResponse(
    statusCode: statusCode,
    requestOptions: RequestOptions(path: path),
    response: mockRawResponse(
      statusCode: statusCode,
      data: error.toJson(),
      path: path,
    ),
  );
}

/// The `{code, message, data}` success envelope.
Map<String, dynamic> envelope(Object? data) => {
  'code': 'OK',
  'message': 'success',
  'data': data,
};
