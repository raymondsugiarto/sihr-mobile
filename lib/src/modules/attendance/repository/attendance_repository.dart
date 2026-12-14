import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/clock_req.dart';
import 'package:injectable/injectable.dart';

@singleton
class AttendanceRepository {
  AttendanceRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<AttendanceEventRes>> clockIn(ClockReq data) =>
      _clock('/attendance/clock-in', data);

  Future<ApiResponse<AttendanceEventRes>> clockOut(ClockReq data) =>
      _clock('/attendance/clock-out', data);

  Future<ApiResponse<PaginationResult<AttendanceDayRes>>> findByFilter(
    AttendanceDayFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/me/attendance-days',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PaginationResult<AttendanceDayRes>.fromJson(
          json as Map<String, dynamic>,
          (item) => AttendanceDayRes.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<AttendanceEventRes>> _clock(
    String path,
    ClockReq data,
  ) async {
    try {
      final response = await dio.post(path, data: data.toJson());
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => AttendanceEventRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
