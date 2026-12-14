import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:hr_mobile/src/modules/overtime_rule/repository/overtime_rule_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late OvertimeRuleRepository repository;

  setUp(() {
    dio = MockDio();
    repository = OvertimeRuleRepository(dio);
  });

  group('OvertimeRuleRepository', () {
    group('findAll', () {
      test(
        'given [nothing], when success [findAll], then returns the rules',
        () async {
          when(dio.get('/overtime-rules')).thenAnswer(
            (_) async => mockRawResponse(
              data: envelope(OvertimeRuleRes.fake().toJson()),
            ),
          );

          final result = await repository.findAll();

          expect(result.data.maxHoursPerDay, 4);
        },
      );

      test(
        'given [nothing], when failed [findAll], then throws ApiErrorResponse',
        () async {
          when(dio.get(any)).thenThrow(mockDioError());

          expect(repository.findAll, throwsA(isA<ApiErrorResponse>()));
        },
      );
    });
  });
}
