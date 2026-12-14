import 'package:dio/dio.dart';
import 'package:hr_mobile/src/config/api/auth_interceptor.dart';
import 'package:hr_mobile/src/config/api/dio_factory.dart';
import 'package:injectable/injectable.dart';

/// Named HTTP clients (MO-HTTP-001).
///
/// * `hr` — authenticated HR API calls; tokens added by [AuthInterceptor].
/// * `hrPublic` — sign-in, refresh, sign-out and password reset (no token).
@module
abstract class DioModule {
  @Named('hrPublic')
  @singleton
  Dio hrPublicDio() => buildDio();

  @Named('hr')
  @singleton
  Dio hrDio(AuthInterceptor authInterceptor) =>
      buildDio(interceptors: [authInterceptor]);
}
