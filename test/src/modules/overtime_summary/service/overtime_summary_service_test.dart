import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';
import 'package:hr_mobile/src/modules/overtime_summary/service/overtime_summary_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockOvertimeSummaryRepository repository;
  late OvertimeSummaryService service;
  final filter = OvertimeSummaryFilterReq.fake();

  setUp(() {
    repository = MockOvertimeSummaryRepository();
    service = OvertimeSummaryService(repository);
  });

  group('OvertimeSummaryService', () {
    group('findByFilter', () {
      test(
        'given [filter], when success [findByFilter], then unwraps data',
        () async {
          final summary = OvertimeSummaryRes.fake();
          when(repository.findByFilter(filter)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => summary),
          );

          expect(await service.findByFilter(filter), summary);
        },
      );

      test(
        'given [filter], when failed [findByFilter], then throws AppError',
        () async {
          when(repository.findByFilter(filter)).thenThrow(Exception('500'));

          expect(() => service.findByFilter(filter), throwsA(isA<AppError>()));
        },
      );
    });
  });
}
