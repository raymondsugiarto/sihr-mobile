import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:injectable/injectable.dart';

/// Adds the bearer token and refreshes it once on a 401 (MO-HTTP-005).
///
/// Requests are queued, so concurrent 401s share one refresh: the backend
/// revokes every session when a used refresh token is sent again.
@singleton
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(this.sessionService, @Named('hrPublic') this.retryDio);

  final SessionService sessionService;
  final Dio retryDio;

  static const String retriedKey = 'auth_retried';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = sessionService.accessToken;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final canRetry =
        err.response?.statusCode == 401 &&
        options.extra[retriedKey] != true &&
        sessionService.isSignedIn;
    if (!canRetry) {
      handler.next(err);
      return;
    }
    try {
      final token = await sessionService.refresh();
      options.headers['Authorization'] = 'Bearer $token';
      options.extra[retriedKey] = true;
      handler.resolve(await retryDio.fetch<dynamic>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    } catch (_) {
      handler.next(err);
    }
  }
}
