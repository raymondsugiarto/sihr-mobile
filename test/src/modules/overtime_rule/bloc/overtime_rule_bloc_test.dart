import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_bloc.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_event.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, OvertimeRuleEvent>;

void main() {
  late MockOvertimeRuleService service;
  final rule = OvertimeRuleRes.fake();
  const appError = AppError('some_exception');

  setUp(() => service = MockOvertimeRuleService());

  group('OvertimeRuleBloc', () {
    blocTest<OvertimeRuleBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => OvertimeRuleBloc(service),
      expect: () => [],
    );

    blocTest<OvertimeRuleBloc, _State>(
      'given [nothing], when success [findAll], then emits [success state]',
      build: () => OvertimeRuleBloc(service),
      act: (bloc) {
        when(service.findAll()).thenAnswer((_) async => rule);
        bloc.add(const OvertimeRuleEvent.findAll());
      },
      expect: () => [
        const _State.loading(),
        BlocState<OvertimeRuleRes, OvertimeRuleEvent>.success(
          data: rule,
          event: const OvertimeRuleEvent.findAll(),
        ),
      ],
    );

    blocTest<OvertimeRuleBloc, _State>(
      'given [nothing], when failed [findAll], then emits [error state]',
      build: () => OvertimeRuleBloc(service),
      act: (bloc) {
        when(service.findAll()).thenThrow(appError);
        bloc.add(const OvertimeRuleEvent.findAll());
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
