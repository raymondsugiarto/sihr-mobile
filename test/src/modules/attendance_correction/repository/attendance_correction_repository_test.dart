import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_create_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_res.dart';
import 'package:hr_mobile/src/modules/attendance_correction/repository/attendance_correction_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late AttendanceCorrectionRepository repository;

  setUp(() {
    dio = MockDio();
    repository = AttendanceCorrectionRepository(dio);
  });

  group('AttendanceCorrectionRepository', () {
    group('findByFilter', () {
      final filter = AttendanceCorrectionFilterReq.fake();
      final page = PaginationResult.fake<AttendanceCorrectionRes>(
        fakeContentGenerator: AttendanceCorrectionRes.fake,
      );

      test(
        'given [AttendanceCorrectionFilterReq], when success [findByFilter], then returns requests',
        () async {
          when(
            dio.get(
              '/me/attendance-corrections',
              queryParameters: filter.toJson(),
            ),
          ).thenAnswer(
            (_) async =>
                mockRawResponse(data: envelope(page.toJson((c) => c.toJson()))),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.items.first.id, page.items.first.id);
          expect(filter.toJson(), {
            'page': 1,
            'pageSize': 20,
            'status': 'pending',
          });
        },
      );

      test(
        'given [AttendanceCorrectionFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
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

    group('create', () {
      final req = AttendanceCorrectionCreateReq.fake();

      test(
        'given [AttendanceCorrectionCreateReq], when success [create], then posts UTC time',
        () async {
          when(
            dio.post('/attendance-corrections', data: req.toJson()),
          ).thenAnswer((_) async => mockRawResponse(statusCode: 201));

          await repository.create(req);

          expect(req.toJson()['requestedAt'], '2026-11-27T10:05:00.000Z');
          verify(
            dio.post('/attendance-corrections', data: req.toJson()),
          ).called(1);
        },
      );

      test(
        'given [AttendanceCorrectionCreateReq], when failed [create], then throws ApiErrorResponse',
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
        'given [id], when success [cancel], then posts to the cancel action',
        () async {
          when(
            dio.post('/attendance-corrections/c1/cancel'),
          ).thenAnswer((_) async => mockRawResponse());

          await repository.cancel('c1');

          verify(dio.post('/attendance-corrections/c1/cancel')).called(1);
        },
      );

      test(
        'given [id], when failed [cancel], then throws ApiErrorResponse',
        () async {
          when(
            dio.post('/attendance-corrections/c1/cancel'),
          ).thenThrow(mockDioError(statusCode: 409));

          expect(
            () => repository.cancel('c1'),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });
  });
}
