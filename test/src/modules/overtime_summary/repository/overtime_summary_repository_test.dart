import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';
import 'package:hr_mobile/src/modules/overtime_summary/repository/overtime_summary_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late OvertimeSummaryRepository repository;
  final filter = OvertimeSummaryFilterReq.fake();

  setUp(() {
    dio = MockDio();
    repository = OvertimeSummaryRepository(dio);
  });

  group('OvertimeSummaryRepository', () {
    group('findByFilter', () {
      test(
        'given [month], when success [findByFilter], then returns the summary',
        () async {
          when(
            dio.get(
              '/me/overtime-summary',
              queryParameters: {'month': '2026-11'},
            ),
          ).thenAnswer(
            (_) async => mockRawResponse(
              data: envelope(OvertimeSummaryRes.fake().toJson()),
            ),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.paidMinutes, 375);
        },
      );

      test(
        'given [month], when failed [findByFilter], then throws ApiErrorResponse',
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
