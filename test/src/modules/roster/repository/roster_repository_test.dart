import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_filter_req.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_res.dart';
import 'package:hr_mobile/src/modules/roster/repository/roster_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late RosterRepository repository;
  final filter = RosterFilterReq.fake();
  final roster = RosterRes.fake();

  setUp(() {
    dio = MockDio();
    repository = RosterRepository(dio);
  });

  group('RosterRepository', () {
    group('findByFilter', () {
      test(
        'given [RosterFilterReq], when success [findByFilter], then returns roster and holidays',
        () async {
          when(
            dio.get('/me/roster', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async => mockRawResponse(data: envelope(roster.toJson())),
          );

          final result = await repository.findByFilter(filter);

          expect(
            result.data.items.first.shift?.name,
            roster.items.first.shift?.name,
          );
          expect(result.data.holidays.first.name, roster.holidays.first.name);
          expect(result.data.timezone, 'Asia/Jakarta');
        },
      );

      test(
        'given [RosterFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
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

  group('RosterRes', () {
    test(
      'given [date], when [assignmentOn/holidayOn], then finds the matching day',
      () {
        expect(roster.assignmentOn('2026-11-30'), roster.items.first);
        expect(roster.assignmentOn('2026-12-01'), isNull);
        expect(roster.holidayOn('2026-12-25'), roster.holidays.first);
        expect(roster.holidayOn('2026-12-01'), isNull);
      },
    );
  });
}
