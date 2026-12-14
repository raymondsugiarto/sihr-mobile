import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_bloc.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_event.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, LeaveTypeEvent>;

void main() {
  late MockLeaveTypeService service;
  final filter = LeaveTypeFilterReq.fake();
  final page = PaginationResult.fake<LeaveTypeRes>(
    fakeContentGenerator: LeaveTypeRes.fake,
  );
  const appError = AppError('some_exception');

  setUp(() => service = MockLeaveTypeService());

  group('LeaveTypeBloc', () {
    blocTest<LeaveTypeBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => LeaveTypeBloc(service),
      expect: () => [],
    );

    blocTest<LeaveTypeBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => LeaveTypeBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => page);
        bloc.add(LeaveTypeEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<PaginationResult<LeaveTypeRes>, LeaveTypeEvent>.success(
          data: page,
          event: LeaveTypeEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<LeaveTypeBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => LeaveTypeBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(LeaveTypeEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
