import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/repository/overtime_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late OvertimeRepository repository;
  final request = OvertimeRequestRes.fake();

  setUp(() {
    dio = MockDio();
    repository = OvertimeRepository(dio);
  });

  group('OvertimeRepository', () {
    group('findByFilter', () {
      final filter = OvertimeRequestFilterReq.fake();
      final page = PaginationResult.fake<OvertimeRequestRes>(
        fakeContentGenerator: OvertimeRequestRes.fake,
      );

      test(
        'given [OvertimeRequestFilterReq], when success [findByFilter], then returns requests',
        () async {
          when(
            dio.get('/me/overtime-requests', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async =>
                mockRawResponse(data: envelope(page.toJson((r) => r.toJson()))),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.items.first.id, page.items.first.id);
        },
      );

      test(
        'given [OvertimeRequestFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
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
        'given [id], when success [findByID], then returns the request',
        () async {
          when(dio.get('/overtime-requests/o1')).thenAnswer(
            (_) async => mockRawResponse(data: envelope(request.toJson())),
          );

          expect((await repository.findByID('o1')).data.id, request.id);
        },
      );

      test(
        'given [id], when failed [findByID], then throws ApiErrorResponse',
        () async {
          when(dio.get(any)).thenThrow(mockDioError(statusCode: 404));

          expect(
            () => repository.findByID('o1'),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('create', () {
      final req = OvertimeRequestCreateReq.fake();

      test(
        'given [req], when success [create], then posts the JSON body',
        () async {
          when(dio.post('/overtime-requests', data: req.toJson())).thenAnswer(
            (_) async => mockRawResponse(data: envelope(request.toJson())),
          );

          final result = await repository.create(req);

          expect(result.data.paidMinutes, 120);
        },
      );

      test(
        'given [req], when failed [create], then throws ApiErrorResponse',
        () async {
          when(
            dio.post(any, data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 422));

          expect(
            () => repository.create(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('cancel', () {
      test(
        'given [id], when success [cancel], then posts to the cancel path',
        () async {
          when(dio.post('/overtime-requests/o1/cancel')).thenAnswer(
            (_) async => mockRawResponse(data: envelope(request.toJson())),
          );

          await repository.cancel('o1');

          verify(dio.post('/overtime-requests/o1/cancel')).called(1);
        },
      );

      test(
        'given [id], when failed [cancel], then throws ApiErrorResponse',
        () async {
          when(dio.post(any)).thenThrow(mockDioError(statusCode: 409));

          expect(
            () => repository.cancel('o1'),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });
  });
}
