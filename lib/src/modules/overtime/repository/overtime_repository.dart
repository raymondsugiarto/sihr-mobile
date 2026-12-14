import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class OvertimeRepository {
  OvertimeRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<PaginationResult<OvertimeRequestRes>>> findByFilter(
    OvertimeRequestFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/me/overtime-requests',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PaginationResult<OvertimeRequestRes>.fromJson(
          json as Map<String, dynamic>,
          (item) => OvertimeRequestRes.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<OvertimeRequestRes>> findByID(String id) async {
    try {
      final response = await dio.get('/overtime-requests/$id');
      response.validateResponse();
      return _request(response);
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<OvertimeRequestRes>> create(
    OvertimeRequestCreateReq data,
  ) async {
    try {
      final response = await dio.post(
        '/overtime-requests',
        data: data.toJson(),
      );
      response.validateResponse();
      return _request(response);
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<void> cancel(String id) async {
    try {
      final response = await dio.post('/overtime-requests/$id/cancel');
      response.validateResponse();
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  ApiResponse<OvertimeRequestRes> _request(Response<dynamic> response) =>
      ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => OvertimeRequestRes.fromJson(json as Map<String, dynamic>),
      );
}
