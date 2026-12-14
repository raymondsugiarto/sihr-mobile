import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/profile/model/password_change_req.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_update_req.dart';
import 'package:injectable/injectable.dart';

@singleton
class ProfileRepository {
  ProfileRepository(@Named('hr') this.dio);

  final Dio dio;

  /// The signed-in employee (`/me/profile`); the ID comes from the token.
  Future<ApiResponse<ProfileRes>> findByID() async {
    try {
      final response = await dio.get('/me/profile');
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => ProfileRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<ProfileRes>> update(ProfileUpdateReq data) async {
    try {
      final response = await dio.patch('/me/profile', data: data.toJson());
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => ProfileRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<void> changePassword(PasswordChangeReq data) async {
    try {
      final response = await dio.post(
        '/auth/password/change',
        data: data.toJson(),
      );
      response.validateResponse();
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
