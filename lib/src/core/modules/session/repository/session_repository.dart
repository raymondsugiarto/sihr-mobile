import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/core/modules/session/model/password_forgot_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:hr_mobile/src/core/modules/session/model/token_refresh_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/token_res.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:injectable/injectable.dart';

/// Public auth endpoints of the HR API (no access token).
@singleton
class SessionRepository {
  SessionRepository(@Named('hrPublic') this.dio);

  final Dio dio;

  Future<ApiResponse<SessionRes>> create(SessionCreateReq data) async {
    try {
      final response = await dio.post('/auth/login', data: data.toJson());
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => SessionRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<TokenRes>> refresh(TokenRefreshReq data) async {
    try {
      final response = await dio.post('/auth/refresh', data: data.toJson());
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => TokenRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<void> delete(TokenRefreshReq data) async {
    try {
      final response = await dio.post('/auth/logout', data: data.toJson());
      response.validateResponse();
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<void> forgotPassword(PasswordForgotReq data) async {
    try {
      final response = await dio.post(
        '/auth/password/forgot',
        data: data.toJson(),
      );
      response.validateResponse();
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
