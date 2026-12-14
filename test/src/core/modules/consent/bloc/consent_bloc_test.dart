import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_bloc.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_event.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, ConsentEvent>;

void main() {
  late MockConsentService service;
  final consent = ConsentRes.fake();
  const appError = AppError('some_exception');

  setUp(() => service = MockConsentService());

  group('ConsentBloc', () {
    blocTest<ConsentBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => ConsentBloc(service),
      expect: () => [],
    );

    blocTest<ConsentBloc, _State>(
      'given [nothing], when success [check], then emits [success state]',
      build: () => ConsentBloc(service),
      act: (bloc) {
        when(service.check()).thenAnswer((_) async => false);
        bloc.add(const ConsentEvent.check());
      },
      expect: () => [
        const _State.loading(),
        const BlocState<bool, ConsentEvent>.success(
          data: false,
          event: ConsentEvent.check(),
        ),
      ],
    );

    blocTest<ConsentBloc, _State>(
      'given [nothing], when failed [check], then emits [error state]',
      build: () => ConsentBloc(service),
      act: (bloc) {
        when(service.check()).thenThrow(appError);
        bloc.add(const ConsentEvent.check());
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<ConsentBloc, _State>(
      'given [nothing], when success [accept], then emits [success state]',
      build: () => ConsentBloc(service),
      act: (bloc) {
        when(service.accept()).thenAnswer((_) async => consent);
        bloc.add(const ConsentEvent.accept());
      },
      expect: () => [
        const _State.loading(),
        BlocState<ConsentRes, ConsentEvent>.success(
          data: consent,
          event: const ConsentEvent.accept(),
        ),
      ],
    );

    blocTest<ConsentBloc, _State>(
      'given [nothing], when failed [accept], then emits [error state]',
      build: () => ConsentBloc(service),
      act: (bloc) {
        when(service.accept()).thenThrow(appError);
        bloc.add(const ConsentEvent.accept());
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );
  });
}
