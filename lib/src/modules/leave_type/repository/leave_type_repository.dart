import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class LeaveTypeRepository {
  LeaveTypeRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<PaginationResult<LeaveTypeRes>>> findByFilter(
    LeaveTypeFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/leave-types',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PaginationResult<LeaveTypeRes>.fromJson(
          json as Map<String, dynamic>,
          (item) => LeaveTypeRes.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
