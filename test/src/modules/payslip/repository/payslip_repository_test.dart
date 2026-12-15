import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:hr_mobile/src/modules/payslip/repository/payslip_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late PayslipRepository repository;

  setUp(() {
    dio = MockDio();
    repository = PayslipRepository(dio);
  });

  group('PayslipRepository', () {
    group('findByFilter', () {
      final filter = PayslipFilterReq.fake();
      final page = PaginationResult.fake<PayslipRes>(
        fakeContentGenerator: PayslipRes.fake,
      );

      test(
        'given [PayslipFilterReq], when success [findByFilter], then returns payslips',
        () async {
          when(
            dio.get('/me/payslips', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async =>
                mockRawResponse(data: envelope(page.toJson((r) => r.toJson()))),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.items.first.id, page.items.first.id);
          expect(result.data.items.first.net, page.items.first.net);
        },
      );

      test(
        'given [PayslipFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
        () async {
          when(
            dio.get(any, queryParameters: anyNamed('queryParameters')),
          ).thenThrow(mockDioError());

          expect(
            () => repository.findByFilter(filter),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('findByID', () {
      test(
        'given [id], when success [findByID], then returns the payslip with lines',
        () async {
          final detail = PayslipDetailRes.fake();
          when(dio.get('/me/payslips/p1')).thenAnswer(
            (_) async => mockRawResponse(data: envelope(detail.toJson())),
          );

          final result = await repository.findByID('p1');

          expect(result.data.lines, hasLength(2));
          expect(result.data.companyName, detail.companyName);
        },
      );

      test(
        'given [unknown id], when failed [findByID], then throws ApiErrorResponse',
        () async {
          when(dio.get(any)).thenThrow(mockDioError(statusCode: 404));

          expect(
            () => repository.findByID('p1'),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('download', () {
      final pdf = <int>[0x25, 0x50, 0x44, 0x46];

      test(
        'given [id], when success [download], then returns the PDF bytes',
        () async {
          when(
            dio.get<List<int>>(
              '/me/payslips/p1/pdf',
              options: anyNamed('options'),
            ),
          ).thenAnswer(
            (_) async => Response<List<int>>(
              requestOptions: RequestOptions(path: '/'),
              statusCode: 200,
              data: pdf,
            ),
          );

          final bytes = await repository.download('p1');

          expect(bytes, isA<Uint8List>());
          expect(bytes, pdf);
          final options =
              verify(
                    dio.get<List<int>>(
                      '/me/payslips/p1/pdf',
                      options: captureAnyNamed('options'),
                    ),
                  ).captured.single
                  as Options;
          expect(options.responseType, ResponseType.bytes);
        },
      );

      test(
        'given [empty body], when success [download], then returns no bytes',
        () async {
          when(
            dio.get<List<int>>(any, options: anyNamed('options')),
          ).thenAnswer(
            (_) async => Response<List<int>>(
              requestOptions: RequestOptions(path: '/'),
              statusCode: 200,
            ),
          );

          expect(await repository.download('p1'), isEmpty);
        },
      );

      test(
        'given [JSON error bytes], when failed [download], then throws the backend error',
        () async {
          final body = utf8.encode(
            jsonEncode(ApiErrorResponse.fake().toJson()),
          );
          when(dio.get<List<int>>(any, options: anyNamed('options'))).thenThrow(
            DioException.badResponse(
              statusCode: 404,
              requestOptions: RequestOptions(path: '/'),
              response: Response<List<int>>(
                requestOptions: RequestOptions(path: '/'),
                statusCode: 404,
                data: body,
              ),
            ),
          );

          expect(
            () => repository.download('p1'),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );

      test(
        'given [non-JSON error bytes], when failed [download], then throws unknown',
        () async {
          when(dio.get<List<int>>(any, options: anyNamed('options'))).thenThrow(
            DioException.badResponse(
              statusCode: 500,
              requestOptions: RequestOptions(path: '/'),
              response: Response<List<int>>(
                requestOptions: RequestOptions(path: '/'),
                statusCode: 500,
                data: utf8.encode('<html>'),
              ),
            ),
          );

          expect(
            () => repository.download('p1'),
            throwsA(AppErrorType.unknown),
          );
        },
      );

      test(
        'given [JSON array bytes], when failed [download], then throws unknown',
        () async {
          when(dio.get<List<int>>(any, options: anyNamed('options'))).thenThrow(
            DioException.badResponse(
              statusCode: 500,
              requestOptions: RequestOptions(path: '/'),
              response: Response<List<int>>(
                requestOptions: RequestOptions(path: '/'),
                statusCode: 500,
                data: utf8.encode('[1]'),
              ),
            ),
          );

          expect(
            () => repository.download('p1'),
            throwsA(AppErrorType.unknown),
          );
        },
      );

      test(
        'given [no response], when failed [download], then maps the transport error',
        () async {
          when(dio.get<List<int>>(any, options: anyNamed('options'))).thenThrow(
            DioException.connectionError(
              requestOptions: RequestOptions(path: '/'),
              reason: 'offline',
            ),
          );

          expect(
            () => repository.download('p1'),
            throwsA(AppErrorType.network),
          );
        },
      );
    });
  });
}
