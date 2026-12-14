import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_bloc.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_event.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, OvertimeSummaryEvent>;

void main() {
  late MockOvertimeSummaryService service;
  final filter = OvertimeSummaryFilterReq.fake();
  final summary = OvertimeSummaryRes.fake();
  const appError = AppError('some_exception');

  setUp(() => service = MockOvertimeSummaryService());

  group('OvertimeSummaryBloc', () {
    blocTest<OvertimeSummaryBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => OvertimeSummaryBloc(service),
      expect: () => [],
    );

    blocTest<OvertimeSummaryBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => OvertimeSummaryBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => summary);
        bloc.add(OvertimeSummaryEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<OvertimeSummaryRes, OvertimeSummaryEvent>.success(
          data: summary,
          event: OvertimeSummaryEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<OvertimeSummaryBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => OvertimeSummaryBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(OvertimeSummaryEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
