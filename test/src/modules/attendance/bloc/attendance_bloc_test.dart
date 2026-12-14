import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_bloc.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_event.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockAttendanceService service;
  final event = AttendanceEventRes.fake();
  final filter = AttendanceDayFilterReq.fake();
  final page = PaginationResult.fake<AttendanceDayRes>(
    fakeContentGenerator: AttendanceDayRes.fake,
  );
  const appError = AppError('some_exception');

  setUp(() => service = MockAttendanceService());

  group('AttendanceBloc', () {
    blocTest<AttendanceBloc, BlocState<dynamic, AttendanceEvent>>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => AttendanceBloc(service),
      expect: () => [],
    );

    blocTest<AttendanceBloc, BlocState<dynamic, AttendanceEvent>>(
      'given [reason], when success [clockIn], then emits [success state]',
      build: () => AttendanceBloc(service),
      act: (bloc) {
        when(service.clockIn(reason: 'r')).thenAnswer((_) async => event);
        bloc.add(const AttendanceEvent.clockIn(reason: 'r'));
      },
      expect: () => [
        const BlocState<dynamic, AttendanceEvent>.loading(),
        BlocState<AttendanceEventRes, AttendanceEvent>.success(
          data: event,
          event: const AttendanceEvent.clockIn(reason: 'r'),
        ),
      ],
    );

    blocTest<AttendanceBloc, BlocState<dynamic, AttendanceEvent>>(
      'given [nothing], when failed [clockIn], then emits [error state]',
      build: () => AttendanceBloc(service),
      act: (bloc) {
        when(service.clockIn(reason: anyNamed('reason'))).thenThrow(appError);
        bloc.add(const AttendanceEvent.clockIn());
      },
      expect: () => [
        const BlocState<dynamic, AttendanceEvent>.loading(),
        const BlocState<dynamic, AttendanceEvent>.error(appError),
      ],
    );

    blocTest<AttendanceBloc, BlocState<dynamic, AttendanceEvent>>(
      'given [nothing], when success [clockOut], then emits [success state]',
      build: () => AttendanceBloc(service),
      act: (bloc) {
        when(
          service.clockOut(reason: anyNamed('reason')),
        ).thenAnswer((_) async => event);
        bloc.add(const AttendanceEvent.clockOut());
      },
      expect: () => [
        const BlocState<dynamic, AttendanceEvent>.loading(),
        BlocState<AttendanceEventRes, AttendanceEvent>.success(
          data: event,
          event: const AttendanceEvent.clockOut(),
        ),
      ],
    );

    blocTest<AttendanceBloc, BlocState<dynamic, AttendanceEvent>>(
      'given [nothing], when failed [clockOut], then emits [error state]',
      build: () => AttendanceBloc(service),
      act: (bloc) {
        when(service.clockOut(reason: anyNamed('reason'))).thenThrow(appError);
        bloc.add(const AttendanceEvent.clockOut());
      },
      expect: () => [
        const BlocState<dynamic, AttendanceEvent>.loading(),
        const BlocState<dynamic, AttendanceEvent>.error(appError),
      ],
    );

    blocTest<AttendanceBloc, BlocState<dynamic, AttendanceEvent>>(
      'given [AttendanceDayFilterReq], when success [findByFilter], then emits [success state]',
      build: () => AttendanceBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => page);
        bloc.add(AttendanceEvent.findByFilter(params: filter));
      },
      expect: () => [
        const BlocState<dynamic, AttendanceEvent>.loading(),
        BlocState<PaginationResult<AttendanceDayRes>, AttendanceEvent>.success(
          data: page,
          event: AttendanceEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<AttendanceBloc, BlocState<dynamic, AttendanceEvent>>(
      'given [AttendanceDayFilterReq], when failed [findByFilter], then emits [error state]',
      build: () => AttendanceBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(AttendanceEvent.findByFilter(params: filter));
      },
      expect: () => [
        const BlocState<dynamic, AttendanceEvent>.loading(),
        const BlocState<dynamic, AttendanceEvent>.error(appError),
      ],
    );
  });
}
