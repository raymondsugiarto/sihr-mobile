import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_create_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class AttendanceCorrectionRepository {
  AttendanceCorrectionRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<PaginationResult<AttendanceCorrectionRes>>> findByFilter(
    AttendanceCorrectionFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/me/attendance-corrections',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PaginationResult<AttendanceCorrectionRes>.fromJson(
          json as Map<String, dynamic>,
          (item) =>
              AttendanceCorrectionRes.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<void> create(AttendanceCorrectionCreateReq data) async {
    try {
      final response = await dio.post(
        '/attendance-corrections',
        data: data.toJson(),
      );
      response.validateResponse();
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<void> cancel(String id) async {
    try {
      final response = await dio.post('/attendance-corrections/$id/cancel');
      response.validateResponse();
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
