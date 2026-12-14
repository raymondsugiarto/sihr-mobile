import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_count_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_read_all_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class NotificationRepository {
  NotificationRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<PaginationResult<NotificationRes>>> findByFilter(
    NotificationFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/notifications',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PaginationResult<NotificationRes>.fromJson(
          json as Map<String, dynamic>,
          (item) => NotificationRes.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<NotificationCountRes>> findUnreadCount() async {
    try {
      final response = await dio.get('/notifications/unread-count');
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => NotificationCountRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<NotificationRes>> read(String id) async {
    try {
      final response = await dio.post('/notifications/$id/read');
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => NotificationRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<NotificationReadAllRes>> readAll() async {
    try {
      final response = await dio.post('/notifications/read-all');
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => NotificationReadAllRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
