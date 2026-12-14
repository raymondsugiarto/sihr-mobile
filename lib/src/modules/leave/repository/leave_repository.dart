import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class LeaveRepository {
  LeaveRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<PaginationResult<LeaveRequestRes>>> findByFilter(
    LeaveRequestFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/me/leave-requests',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PaginationResult<LeaveRequestRes>.fromJson(
          json as Map<String, dynamic>,
          (item) => LeaveRequestRes.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<LeaveRequestRes>> findByID(String id) async {
    try {
      final response = await dio.get('/leave-requests/$id');
      response.validateResponse();
      return _request(response);
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  /// JSON when there is no attachment, multipart/form-data with a `file` part
  /// otherwise (the backend accepts both).
  Future<ApiResponse<LeaveRequestRes>> create(
    LeaveRequestCreateReq data,
  ) async {
    try {
      final attachment = data.attachment;
      final Object body = attachment == null
          ? data.toJson()
          : FormData.fromMap({
              ...data.toJson(),
              'file': MultipartFile.fromBytes(
                attachment.bytes,
                filename: attachment.name,
                contentType: DioMediaType.parse(attachment.contentType),
              ),
            });
      final response = await dio.post('/leave-requests', data: body);
      response.validateResponse();
      return _request(response);
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<void> cancel(String id) async {
    try {
      final response = await dio.post('/leave-requests/$id/cancel');
      response.validateResponse();
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  /// The attachment needs the bearer header, so it is downloaded as bytes
  /// through the authenticated client.
  Future<Uint8List> downloadAttachment(String id) async {
    try {
      final response = await dio.get<List<int>>(
        '/leave-requests/$id/attachment',
        options: Options(responseType: ResponseType.bytes),
      );
      response.validateResponse();
      return Uint8List.fromList(response.data ?? const <int>[]);
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  ApiResponse<LeaveRequestRes> _request(Response<dynamic> response) =>
      ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => LeaveRequestRes.fromJson(json as Map<String, dynamic>),
      );
}
