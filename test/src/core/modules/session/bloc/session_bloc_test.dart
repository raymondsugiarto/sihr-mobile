import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';
import 'package:hr_mobile/src/core/modules/session/model/password_forgot_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockSessionService service;
  final session = SessionRes.fake();
  final createReq = SessionCreateReq.fake();
  final forgotReq = PasswordForgotReq.fake();
  const appError = AppError('some_exception');

  setUp(() => service = MockSessionService());

  group('SessionBloc', () {
    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => SessionBloc(service),
      expect: () => [],
    );

    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [SessionCreateReq], when success [create], then emits [success state]',
      build: () => SessionBloc(service),
      act: (bloc) {
        when(service.create(any)).thenAnswer((_) async => session);
        bloc.add(SessionEvent.create(data: createReq));
      },
      expect: () => [
        const BlocState<dynamic, SessionEvent>.loading(),
        BlocState<SessionRes, SessionEvent>.success(
          data: session,
          event: SessionEvent.create(data: createReq),
        ),
      ],
    );

    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [SessionCreateReq], when failed [create], then emits [error state]',
      build: () => SessionBloc(service),
      act: (bloc) {
        when(service.create(any)).thenThrow(appError);
        bloc.add(SessionEvent.create(data: createReq));
      },
      expect: () => [
        const BlocState<dynamic, SessionEvent>.loading(),
        const BlocState<dynamic, SessionEvent>.error(appError),
      ],
    );

    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [session], when success [delete], then emits [success state]',
      build: () => SessionBloc(service),
      act: (bloc) {
        when(service.delete()).thenAnswer((_) async {});
        bloc.add(const SessionEvent.delete());
      },
      expect: () => [
        const BlocState<dynamic, SessionEvent>.loading(),
        const BlocState<void, SessionEvent>.success(
          event: SessionEvent.delete(),
        ),
      ],
    );

    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [session], when failed [delete], then emits [error state]',
      build: () => SessionBloc(service),
      act: (bloc) {
        when(service.delete()).thenThrow(appError);
        bloc.add(const SessionEvent.delete());
      },
      expect: () => [
        const BlocState<dynamic, SessionEvent>.loading(),
        const BlocState<dynamic, SessionEvent>.error(appError),
      ],
    );

    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [remembered code], when success [findCompanyCode], then emits [success state]',
      build: () => SessionBloc(service),
      act: (bloc) {
        when(service.findCompanyCode()).thenReturn('ACME');
        bloc.add(const SessionEvent.findCompanyCode());
      },
      expect: () => [
        const BlocState<String?, SessionEvent>.success(
          data: 'ACME',
          event: SessionEvent.findCompanyCode(),
        ),
      ],
    );

    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [storage failure], when failed [findCompanyCode], then emits [error state]',
      build: () => SessionBloc(service),
      act: (bloc) {
        when(service.findCompanyCode()).thenThrow(appError);
        bloc.add(const SessionEvent.findCompanyCode());
      },
      expect: () => [const BlocState<dynamic, SessionEvent>.error(appError)],
    );

    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [PasswordForgotReq], when success [forgotPassword], then emits [success state]',
      build: () => SessionBloc(service),
      act: (bloc) {
        when(service.forgotPassword(any)).thenAnswer((_) async {});
        bloc.add(SessionEvent.forgotPassword(data: forgotReq));
      },
      expect: () => [
        const BlocState<dynamic, SessionEvent>.loading(),
        BlocState<void, SessionEvent>.success(
          event: SessionEvent.forgotPassword(data: forgotReq),
        ),
      ],
    );

    blocTest<SessionBloc, BlocState<dynamic, SessionEvent>>(
      'given [PasswordForgotReq], when failed [forgotPassword], then emits [error state]',
      build: () => SessionBloc(service),
      act: (bloc) {
        when(service.forgotPassword(any)).thenThrow(appError);
        bloc.add(SessionEvent.forgotPassword(data: forgotReq));
      },
      expect: () => [
        const BlocState<dynamic, SessionEvent>.loading(),
        const BlocState<dynamic, SessionEvent>.error(appError),
      ],
    );
  });
}
