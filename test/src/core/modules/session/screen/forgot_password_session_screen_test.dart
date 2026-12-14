import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';
import 'package:hr_mobile/src/core/modules/session/model/password_forgot_req.dart';
import 'package:hr_mobile/src/core/modules/session/screen/forgot_password_session_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:mocktail/mocktail.dart';

class MockSessionBloc
    extends MockBloc<SessionEvent, BlocState<dynamic, SessionEvent>>
    implements SessionBloc {}

void main() {
  late MockSessionBloc bloc;

  setUpAll(() => registerFallbackValue(const SessionEvent.delete()));

  setUp(() {
    bloc = MockSessionBloc();
    getIt.registerSingleton<SessionBloc>(bloc);
  });

  tearDown(() async => getIt.reset());

  Future<void> pump(WidgetTester tester) =>
      tester.pumpWidget(const MaterialApp(home: ForgotPasswordSessionScreen()));

  group('ForgotPasswordSessionScreen', () {
    testWidgets(
      'given [remembered code], when [opened], then pre-fills the company code',
      (tester) async {
        whenListen(
          bloc,
          Stream<BlocState<dynamic, SessionEvent>>.fromIterable([
            const BlocState<String?, SessionEvent>.success(
              data: 'ACME',
              event: SessionEvent.findCompanyCode(),
            ),
          ]),
          initialState: const BlocState<dynamic, SessionEvent>.initial(),
        );

        await pump(tester);
        await tester.pump();

        expect(find.text('ACME'), findsOneWidget);
        verify(() => bloc.add(const SessionEvent.findCompanyCode())).called(1);
      },
    );

    testWidgets(
      'given [empty form], when [submit], then shows validation and sends nothing',
      (tester) async {
        when(
          () => bloc.state,
        ).thenReturn(const BlocState<dynamic, SessionEvent>.initial());

        await pump(tester);
        await tester.tap(find.text('session.forgot.submit'));
        await tester.pump();

        expect(find.text('validation.required'), findsWidgets);
        verifyNever(
          () => bloc.add(
            any(
              that: isA<SessionEvent>().having(
                (e) => e.mapOrNull(forgotPassword: (_) => true),
                'forgotPassword',
                true,
              ),
            ),
          ),
        );
      },
    );

    testWidgets(
      'given [valid form], when [submit], then sends forgotPassword event',
      (tester) async {
        when(
          () => bloc.state,
        ).thenReturn(const BlocState<dynamic, SessionEvent>.initial());

        await pump(tester);
        await tester.enterText(find.byType(TextField).at(0), 'acme');
        await tester.enterText(
          find.byType(TextField).at(1),
          'citra@acme.test ',
        );
        await tester.tap(find.text('session.forgot.submit'));
        await tester.pump();

        final captured = verify(() => bloc.add(captureAny())).captured;
        final req = captured
            .whereType<SessionEvent>()
            .map((e) => e.mapOrNull(forgotPassword: (f) => f.data))
            .whereType<PasswordForgotReq>()
            .single;
        expect(req.companyCode, 'ACME');
        expect(req.email, 'citra@acme.test');
      },
    );

    testWidgets(
      'given [forgotPassword success], when [listener], then shows snackbar and pops',
      (tester) async {
        whenListen(
          bloc,
          Stream<BlocState<dynamic, SessionEvent>>.fromIterable([
            BlocState<void, SessionEvent>.success(
              event: SessionEvent.forgotPassword(
                data: PasswordForgotReq.fake(),
              ),
            ),
          ]),
          initialState: const BlocState<dynamic, SessionEvent>.initial(),
        );

        final router = GoRouter(
          initialLocation: AppRoute.createSession.path,
          routes: [
            GoRoute(
              path: AppRoute.createSession.path,
              builder: (context, _) => Scaffold(
                body: TextButton(
                  onPressed: () =>
                      context.push(AppRoute.forgotPasswordSession.path),
                  child: const Text('go-forgot'),
                ),
              ),
            ),
            GoRoute(
              path: AppRoute.forgotPasswordSession.path,
              builder: (_, _) => const ForgotPasswordSessionScreen(),
            ),
          ],
        );

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        await tester.tap(find.text('go-forgot'));
        await tester.pumpAndSettle();

        expect(find.text('session.forgot.success'), findsOneWidget);
        expect(find.text('go-forgot'), findsOneWidget);
      },
    );

    testWidgets(
      'given [error state], when [listener], then shows the message',
      (tester) async {
        whenListen(
          bloc,
          Stream<BlocState<dynamic, SessionEvent>>.fromIterable([
            const BlocState<dynamic, SessionEvent>.error(
              AppError('request failed'),
            ),
          ]),
          initialState: const BlocState<dynamic, SessionEvent>.initial(),
        );

        await pump(tester);
        await tester.pump();

        expect(find.text('request failed'), findsOneWidget);
      },
    );
  });
}
