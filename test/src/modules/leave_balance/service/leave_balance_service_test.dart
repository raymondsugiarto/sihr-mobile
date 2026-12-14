import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';
import 'package:hr_mobile/src/modules/leave_balance/service/leave_balance_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockLeaveBalanceRepository repository;
  late LeaveBalanceService service;
  final filter = LeaveBalanceFilterReq.fake();

  setUp(() {
    repository = MockLeaveBalanceRepository();
    service = LeaveBalanceService(repository);
  });

  group('LeaveBalanceService', () {
    group('findByFilter', () {
      test(
        'given [filter], when success [findByFilter], then unwraps data',
        () async {
          final list = [LeaveBalanceRes.fake()];
          when(repository.findByFilter(filter)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => list),
          );

          expect(await service.findByFilter(filter), list);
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
