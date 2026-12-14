import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/roster/bloc/roster_bloc.dart';
import 'package:hr_mobile/src/modules/roster/bloc/roster_event.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_filter_req.dart';
import 'package:hr_mobile/src/modules/roster/model/roster_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockRosterService service;
  final filter = RosterFilterReq.fake();
  final roster = RosterRes.fake();
  const appError = AppError('some_exception');

  setUp(() => service = MockRosterService());

  group('RosterBloc', () {
    blocTest<RosterBloc, BlocState<dynamic, RosterEvent>>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => RosterBloc(service),
      expect: () => [],
    );

    blocTest<RosterBloc, BlocState<dynamic, RosterEvent>>(
      'given [RosterFilterReq], when success [findByFilter], then emits [success state]',
      build: () => RosterBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => roster);
        bloc.add(RosterEvent.findByFilter(params: filter));
      },
      expect: () => [
        const BlocState<dynamic, RosterEvent>.loading(),
        BlocState<RosterRes, RosterEvent>.success(
          data: roster,
          event: RosterEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<RosterBloc, BlocState<dynamic, RosterEvent>>(
      'given [RosterFilterReq], when failed [findByFilter], then emits [error state]',
      build: () => RosterBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(RosterEvent.findByFilter(params: filter));
      },
      expect: () => [
        const BlocState<dynamic, RosterEvent>.loading(),
        const BlocState<dynamic, RosterEvent>.error(appError),
      ],
    );
  });
}
