import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class OvertimeRuleRepository {
  OvertimeRuleRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<OvertimeRuleRes>> findAll() async {
    try {
      final response = await dio.get('/overtime-rules');
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => OvertimeRuleRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
