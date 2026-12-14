import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_bloc.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_event.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, LeaveCalendarEvent>;

void main() {
  late MockLeaveCalendarService service;
  final filter = LeaveCalendarFilterReq.fake();
  final calendar = LeaveCalendarRes.fake();
  const appError = AppError('some_exception');

  setUp(() => service = MockLeaveCalendarService());

  group('LeaveCalendarBloc', () {
    blocTest<LeaveCalendarBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => LeaveCalendarBloc(service),
      expect: () => [],
    );

    blocTest<LeaveCalendarBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => LeaveCalendarBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => calendar);
        bloc.add(LeaveCalendarEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<LeaveCalendarRes, LeaveCalendarEvent>.success(
          data: calendar,
          event: LeaveCalendarEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<LeaveCalendarBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => LeaveCalendarBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(LeaveCalendarEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
