import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class OvertimeSummaryRepository {
  OvertimeSummaryRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<OvertimeSummaryRes>> findByFilter(
    OvertimeSummaryFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/me/overtime-summary',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => OvertimeSummaryRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
