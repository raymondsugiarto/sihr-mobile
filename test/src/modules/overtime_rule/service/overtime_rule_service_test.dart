import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:hr_mobile/src/modules/overtime_rule/service/overtime_rule_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockOvertimeRuleRepository repository;
  late OvertimeRuleService service;

  setUp(() {
    repository = MockOvertimeRuleRepository();
    service = OvertimeRuleService(repository);
  });

  group('OvertimeRuleService', () {
    group('findAll', () {
      test(
        'given [nothing], when success [findAll], then unwraps data',
        () async {
          final rule = OvertimeRuleRes.fake();
          when(repository.findAll()).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => rule),
          );

          expect(await service.findAll(), rule);
        },
      );

      test(
        'given [nothing], when failed [findAll], then throws AppError',
        () async {
          when(repository.findAll()).thenThrow(Exception('500'));

          expect(service.findAll, throwsA(isA<AppError>()));
        },
      );
    });
  });
}
