import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/clock_req.dart';
import 'package:hr_mobile/src/modules/attendance/repository/attendance_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late AttendanceRepository repository;
  final clockReq = ClockReq.fake();
  final event = AttendanceEventRes.fake();

  setUp(() {
    dio = MockDio();
    repository = AttendanceRepository(dio);
  });

  group('AttendanceRepository', () {
    for (final entry in {
      'clockIn': '/attendance/clock-in',
      'clockOut': '/attendance/clock-out',
    }.entries) {
      group(entry.key, () {
        Future<dynamic> call() => entry.key == 'clockIn'
            ? repository.clockIn(clockReq)
            : repository.clockOut(clockReq);

        test(
          'given [ClockReq], when success [${entry.key}], then returns the event',
          () async {
            when(dio.post(entry.value, data: clockReq.toJson())).thenAnswer(
              (_) async => mockRawResponse(
                statusCode: 201,
                data: envelope(event.toJson()),
              ),
            );

            final result = await call();

            expect(result.data.id, event.id);
            expect(result.data.workLocation?.code, event.workLocation?.code);
          },
        );

        test(
          'given [ClockReq], when failed [${entry.key}], then throws ApiErrorResponse',
          () async {
            when(
              dio.post(entry.value, data: anyNamed('data')),
            ).thenThrow(mockDioError(statusCode: 422));

            expect(call, throwsA(isA<ApiErrorResponse>()));
          },
        );
      });
    }

    group('findByFilter', () {
      final filter = AttendanceDayFilterReq.fake();
      final page = PaginationResult.fake<AttendanceDayRes>(
        fakeContentGenerator: AttendanceDayRes.fake,
      );

      test(
        'given [AttendanceDayFilterReq], when success [findByFilter], then returns days',
        () async {
          when(
            dio.get('/me/attendance-days', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async =>
                mockRawResponse(data: envelope(page.toJson((d) => d.toJson()))),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.items, hasLength(page.items.length));
          expect(
            result.data.items.first.clockIn?.id,
            page.items.first.clockIn?.id,
          );
          expect(filter.toJson(), {
            'startDate': '2026-11-01',
            'endDate': '2026-11-30',
          });
        },
      );

      test(
        'given [AttendanceDayFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
        () async {
          when(
            dio.get(
              '/me/attendance-days',
              queryParameters: anyNamed('queryParameters'),
            ),
          ).thenThrow(mockDioError());

          expect(
            () => repository.findByFilter(filter),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });
  });
}
