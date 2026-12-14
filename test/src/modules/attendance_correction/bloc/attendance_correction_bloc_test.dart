import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance_correction/bloc/attendance_correction_bloc.dart';
import 'package:hr_mobile/src/modules/attendance_correction/bloc/attendance_correction_event.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_create_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, AttendanceCorrectionEvent>;

void main() {
  late MockAttendanceCorrectionService service;
  final filter = AttendanceCorrectionFilterReq.fake();
  final req = AttendanceCorrectionCreateReq.fake();
  final page = PaginationResult.fake<AttendanceCorrectionRes>(
    fakeContentGenerator: AttendanceCorrectionRes.fake,
  );
  const appError = AppError('some_exception');

  setUp(() => service = MockAttendanceCorrectionService());

  group('AttendanceCorrectionBloc', () {
    blocTest<AttendanceCorrectionBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => AttendanceCorrectionBloc(service),
      expect: () => [],
    );

    blocTest<AttendanceCorrectionBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => AttendanceCorrectionBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => page);
        bloc.add(AttendanceCorrectionEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<
          PaginationResult<AttendanceCorrectionRes>,
          AttendanceCorrectionEvent
        >.success(
          data: page,
          event: AttendanceCorrectionEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<AttendanceCorrectionBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => AttendanceCorrectionBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(AttendanceCorrectionEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<AttendanceCorrectionBloc, _State>(
      'given [req], when success [create], then emits [success state]',
      build: () => AttendanceCorrectionBloc(service),
      act: (bloc) {
        when(service.create(any)).thenAnswer((_) async {});
        bloc.add(AttendanceCorrectionEvent.create(data: req));
      },
      expect: () => [
        const _State.loading(),
        BlocState<void, AttendanceCorrectionEvent>.success(
          event: AttendanceCorrectionEvent.create(data: req),
        ),
      ],
    );

    blocTest<AttendanceCorrectionBloc, _State>(
      'given [req], when failed [create], then emits [error state]',
      build: () => AttendanceCorrectionBloc(service),
      act: (bloc) {
        when(service.create(any)).thenThrow(appError);
        bloc.add(AttendanceCorrectionEvent.create(data: req));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<AttendanceCorrectionBloc, _State>(
      'given [id], when success [cancel], then emits [success state]',
      build: () => AttendanceCorrectionBloc(service),
      act: (bloc) {
        when(service.cancel(any)).thenAnswer((_) async {});
        bloc.add(const AttendanceCorrectionEvent.cancel(id: 'c1'));
      },
      expect: () => [
        const _State.loading(),
        const BlocState<void, AttendanceCorrectionEvent>.success(
          event: AttendanceCorrectionEvent.cancel(id: 'c1'),
        ),
      ],
    );

    blocTest<AttendanceCorrectionBloc, _State>(
      'given [id], when failed [cancel], then emits [error state]',
      build: () => AttendanceCorrectionBloc(service),
      act: (bloc) {
        when(service.cancel(any)).thenThrow(appError);
        bloc.add(const AttendanceCorrectionEvent.cancel(id: 'c1'));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
