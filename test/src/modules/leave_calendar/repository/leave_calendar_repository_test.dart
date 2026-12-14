import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_res.dart';
import 'package:hr_mobile/src/modules/leave_calendar/repository/leave_calendar_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late LeaveCalendarRepository repository;

  setUp(() {
    dio = MockDio();
    repository = LeaveCalendarRepository(dio);
  });

  group('LeaveCalendarRepository', () {
    group('findByFilter', () {
      final filter = LeaveCalendarFilterReq.fake();
      final calendar = LeaveCalendarRes.fake();

      test(
        'given [LeaveCalendarFilterReq], when success [findByFilter], then returns the calendar',
        () async {
          when(
            dio.get('/leave-calendar', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async => mockRawResponse(data: envelope(calendar.toJson())),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.days.single.date, '2026-11-10');
          expect(result.data.days.single.entries.single.units, 1);
          expect(filter.toJson(), {
            'startDate': '2026-11-01',
            'endDate': '2026-11-30',
          });
        },
      );

      test(
        'given [LeaveCalendarFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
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
  });
}
