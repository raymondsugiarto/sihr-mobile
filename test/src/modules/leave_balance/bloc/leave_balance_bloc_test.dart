import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_bloc.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_event.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, LeaveBalanceEvent>;

void main() {
  late MockLeaveBalanceService service;
  final filter = LeaveBalanceFilterReq.fake();
  final list = [LeaveBalanceRes.fake()];
  const appError = AppError('some_exception');

  setUp(() => service = MockLeaveBalanceService());

  group('LeaveBalanceBloc', () {
    blocTest<LeaveBalanceBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => LeaveBalanceBloc(service),
      expect: () => [],
    );

    blocTest<LeaveBalanceBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => LeaveBalanceBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => list);
        bloc.add(LeaveBalanceEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<List<LeaveBalanceRes>, LeaveBalanceEvent>.success(
          data: list,
          event: LeaveBalanceEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<LeaveBalanceBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => LeaveBalanceBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(LeaveBalanceEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
