import 'package:dio/dio.dart';
import 'package:hr_mobile/src/core/extension/dio_exception_extension.dart';
import 'package:hr_mobile/src/core/extension/response_extension.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_create_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_filter_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_res.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:injectable/injectable.dart';

@singleton
class ConsentRepository {
  ConsentRepository(@Named('hr') this.dio);

  final Dio dio;

  Future<ApiResponse<PaginationResult<ConsentRes>>> findByFilter(
    ConsentFilterReq params,
  ) async {
    try {
      final response = await dio.get(
        '/consents/me',
        queryParameters: params.toJson(),
      );
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => PaginationResult<ConsentRes>.fromJson(
          json as Map<String, dynamic>,
          (item) => ConsentRes.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }

  /// 201 for a new consent, 200 when the latest version is already accepted.
  Future<ApiResponse<ConsentRes>> create(ConsentCreateReq data) async {
    try {
      final response = await dio.post('/consents', data: data.toJson());
      response.validateResponse();
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => ConsentRes.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw e.handleDioException();
    }
  }
}
