import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, OvertimeEvent>;

void main() {
  late MockOvertimeService service;
  final filter = OvertimeRequestFilterReq.fake();
  final req = OvertimeRequestCreateReq.fake();
  final request = OvertimeRequestRes.fake();
  final page = PaginationResult.fake<OvertimeRequestRes>(
    fakeContentGenerator: OvertimeRequestRes.fake,
  );
  const appError = AppError('some_exception');

  setUp(() => service = MockOvertimeService());

  group('OvertimeBloc', () {
    blocTest<OvertimeBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => OvertimeBloc(service),
      expect: () => [],
    );

    blocTest<OvertimeBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => OvertimeBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => page);
        bloc.add(OvertimeEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<PaginationResult<OvertimeRequestRes>, OvertimeEvent>.success(
          data: page,
          event: OvertimeEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<OvertimeBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => OvertimeBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(OvertimeEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<OvertimeBloc, _State>(
      'given [id], when success [findByID], then emits [success state]',
      build: () => OvertimeBloc(service),
      act: (bloc) {
        when(service.findByID('o1')).thenAnswer((_) async => request);
        bloc.add(const OvertimeEvent.findByID(id: 'o1'));
      },
      expect: () => [
        const _State.loading(),
        BlocState<OvertimeRequestRes, OvertimeEvent>.success(
          data: request,
          event: const OvertimeEvent.findByID(id: 'o1'),
        ),
      ],
    );

    blocTest<OvertimeBloc, _State>(
      'given [id], when failed [findByID], then emits [error state]',
      build: () => OvertimeBloc(service),
      act: (bloc) {
        when(service.findByID('o1')).thenThrow(appError);
        bloc.add(const OvertimeEvent.findByID(id: 'o1'));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<OvertimeBloc, _State>(
      'given [req], when success [create], then emits [success state]',
      build: () => OvertimeBloc(service),
      act: (bloc) {
        when(service.create(req)).thenAnswer((_) async => request);
        bloc.add(OvertimeEvent.create(data: req));
      },
      expect: () => [
        const _State.loading(),
        BlocState<OvertimeRequestRes, OvertimeEvent>.success(
          data: request,
          event: OvertimeEvent.create(data: req),
        ),
      ],
    );

    blocTest<OvertimeBloc, _State>(
      'given [req], when failed [create], then emits [error state]',
      build: () => OvertimeBloc(service),
      act: (bloc) {
        when(service.create(req)).thenThrow(appError);
        bloc.add(OvertimeEvent.create(data: req));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<OvertimeBloc, _State>(
      'given [id], when success [cancel], then emits [success state]',
      build: () => OvertimeBloc(service),
      act: (bloc) {
        when(service.cancel('o1')).thenAnswer((_) async {});
        bloc.add(const OvertimeEvent.cancel(id: 'o1'));
      },
      expect: () => [
        const _State.loading(),
        const BlocState<void, OvertimeEvent>.success(
          event: OvertimeEvent.cancel(id: 'o1'),
        ),
      ],
    );

    blocTest<OvertimeBloc, _State>(
      'given [id], when failed [cancel], then emits [error state]',
      build: () => OvertimeBloc(service),
      act: (bloc) {
        when(service.cancel('o1')).thenThrow(appError);
        bloc.add(const OvertimeEvent.cancel(id: 'o1'));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
