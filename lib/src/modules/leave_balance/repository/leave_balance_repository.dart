import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';
import 'package:injectable/injectable.dart';

@singleton
class LeaveBalanceRepository {
  LeaveBalanceRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<List<LeaveBalanceRes>>> findByFilter(
    LeaveBalanceFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/me/leave-balances',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => (json as List<dynamic>)
            .map((e) => LeaveBalanceRes.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
