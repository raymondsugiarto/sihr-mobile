import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';
import 'package:hr_mobile/src/modules/leave_balance/repository/leave_balance_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late LeaveBalanceRepository repository;

  setUp(() {
    dio = MockDio();
    repository = LeaveBalanceRepository(dio);
  });

  group('LeaveBalanceRepository', () {
    group('findByFilter', () {
      final filter = LeaveBalanceFilterReq.fake();
      final balance = LeaveBalanceRes.fake();

      test(
        'given [LeaveBalanceFilterReq], when success [findByFilter], then returns the list',
        () async {
          when(
            dio.get('/me/leave-balances', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async => mockRawResponse(data: envelope([balance.toJson()])),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.single.remaining, 7.5);
          expect(result.data.single.id, balance.id);
          expect(filter.toJson(), {'year': 2026});
        },
      );

      test(
        'given [LeaveBalanceFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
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
