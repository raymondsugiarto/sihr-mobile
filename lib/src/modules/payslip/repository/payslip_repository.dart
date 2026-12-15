import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class PayslipRepository {
  PayslipRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<PaginationResult<PayslipRes>>> findByFilter(
    PayslipFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/me/payslips',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PaginationResult<PayslipRes>.fromJson(
          json as Map<String, dynamic>,
          (item) => PayslipRes.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<ApiResponse<PayslipDetailRes>> findByID(String id) async {
    try {
      final response = await dio.get('/me/payslips/$id');
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PayslipDetailRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  /// The payslip PDF bytes (`application/pdf`, not the JSON envelope).
  Future<Uint8List> download(String id) async {
    try {
      final response = await dio.get<List<int>>(
        '/me/payslips/$id/pdf',
        options: Options(
          responseType: ResponseType.bytes,
          headers: {Headers.acceptHeader: 'application/pdf'},
        ),
      );
      response.validateResponse();
      return Uint8List.fromList(response.data ?? const <int>[]);
    } on DioException catch (e) {
      throw _decodeErrorBody(e).handleDioException();
    }
  }

  /// A failed byte download carries the JSON error envelope as bytes; decode
  /// it so the shared error mapping can read the backend code.
  DioException _decodeErrorBody(DioException error) {
    final response = error.response;
    final body = response?.data;
    if (response == null || body is! List<int>) {
      return error;
    }
    try {
      final decoded = jsonDecode(utf8.decode(body));
      if (decoded is Map<String, dynamic>) {
        return error.copyWith(
          response: Response<dynamic>(
            requestOptions: response.requestOptions,
            statusCode: response.statusCode,
            data: decoded,
          ),
        );
      }
    } on FormatException {
      // Not JSON: keep the transport-level mapping.
    }
    return error;
  }
}
