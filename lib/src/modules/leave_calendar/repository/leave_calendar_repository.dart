import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class LeaveCalendarRepository {
  LeaveCalendarRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<LeaveCalendarRes>> findByFilter(
    LeaveCalendarFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/leave-calendar',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => LeaveCalendarRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
