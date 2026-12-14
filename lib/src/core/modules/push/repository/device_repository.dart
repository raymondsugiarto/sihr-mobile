import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_create_req.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_res.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_unregister_req.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:injectable/injectable.dart';

@singleton
class DeviceRepository {
  DeviceRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<DeviceRes>> create(DeviceCreateReq data) async {
    try {
      final response = await dio.post('/devices', data: data.toJson());
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => DeviceRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  Future<void> unregister(DeviceUnregisterReq data) async {
    try {
      final response = await dio.post(
        '/devices/unregister',
        data: data.toJson(),
      );
      response.validateResponse();
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
