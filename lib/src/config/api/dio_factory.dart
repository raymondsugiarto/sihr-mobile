import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:hr_mobile/flavors.dart';

/// Builds a [Dio] for the HR API. TLS validation is never disabled (MO-SEC-001).
Dio buildDio({List<Interceptor> interceptors = const []}) {
  final timeout = Duration(seconds: F.apiTimeoutSeconds);
  final dio = Dio(
    BaseOptions(
      baseUrl: F.apiBaseUrl,
      connectTimeout: timeout,
      receiveTimeout: timeout,
      sendTimeout: timeout,
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
    ),
  );
  dio.interceptors.addAll(interceptors);
  if (F.networkLogEnabled) {
    dio.interceptors.add(buildLogInterceptor());
  }
  return dio;
}

/// Logs method, URL and status only: never headers (tokens) or bodies
/// (personal data, locations) (MO-SEC-002, MO-LOG-001).
Interceptor buildLogInterceptor() => LogInterceptor(
  request: true,
  requestHeader: false,
  requestBody: false,
  responseHeader: false,
  responseBody: false,
  error: true,
  logPrint: (line) => log(line.toString(), name: 'http'),
);
