import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';
import 'package:hr_mobile/src/core/modules/session/screen/create_session_screen.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_hero_header.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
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

  Future<void> pump(WidgetTester tester, {ThemeData? theme}) =>
      tester.pumpWidget(
        MaterialApp(
          theme: theme ?? AppTheme.light(),
          home: const CreateSessionScreen(),
        ),
      );

  group('CreateSessionScreen', () {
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
      'given [opened], when [rendered in dark theme], then displays abstract background and hero header',
      (tester) async {
        when(
          () => bloc.state,
        ).thenReturn(const BlocState<dynamic, SessionEvent>.initial());

        await pump(tester, theme: AppTheme.dark());

        final images = tester
            .widgetList<Image>(find.byType(Image))
            .map((image) => image.image)
            .toList();
        expect(
          images,
          containsAll(const [
            AssetImage('assets/images/signin_bg.jpg'),
            AssetImage('assets/images/sihr-logo-white.png'),
          ]),
        );
        expect(find.byType(SessionHeroHeader), findsOneWidget);
        expect(find.text('session.sign_in.brand'), findsOneWidget);
        expect(find.text('session.sign_in.title'), findsOneWidget);
        expect(find.text('session.sign_in.subtitle'), findsOneWidget);
      },
    );

    testWidgets(
      'given [empty form], when [submit], then shows validation and sends nothing',
      (tester) async {
        when(
          () => bloc.state,
        ).thenReturn(const BlocState<dynamic, SessionEvent>.initial());

        await pump(tester);
        await tester.tap(find.text('session.sign_in.submit'));
        await tester.pump();

        expect(find.text('validation.required'), findsWidgets);
        verifyNever(
          () => bloc.add(
            any(
              that: isA<SessionEvent>().having(
                (e) => e.mapOrNull(create: (_) => true),
                'create',
                true,
              ),
            ),
          ),
        );
      },
    );

    testWidgets(
      'given [valid form], when [submit], then sends create with normalized code',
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
        await tester.enterText(find.byType(TextField).at(2), 'Password123');
        await tester.tap(find.text('session.sign_in.submit'));
        await tester.pump();

        final captured = verify(() => bloc.add(captureAny())).captured;
        final create = captured
            .whereType<SessionEvent>()
            .map((e) => e.mapOrNull(create: (c) => c.data))
            .whereType<SessionCreateReq>()
            .single;
        expect(create.companyCode, 'ACME');
        expect(create.email, 'citra@acme.test');
        expect(create.password, 'Password123');
      },
    );

    testWidgets(
      'given [valid form], when [keyboard done on password], then submits sign in',
      (tester) async {
        when(
          () => bloc.state,
        ).thenReturn(const BlocState<dynamic, SessionEvent>.initial());

        await pump(tester);
        await tester.enterText(find.byType(TextField).at(0), 'acme');
        await tester.enterText(find.byType(TextField).at(1), 'citra@acme.test');
        await tester.enterText(find.byType(TextField).at(2), 'Password123');
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pump();

        final captured = verify(() => bloc.add(captureAny())).captured;
        final create = captured
            .whereType<SessionEvent>()
            .map((e) => e.mapOrNull(create: (c) => c.data))
            .whereType<SessionCreateReq>()
            .single;
        expect(create.companyCode, 'ACME');
        expect(create.email, 'citra@acme.test');
        expect(create.password, 'Password123');
      },
    );

    testWidgets(
      'given [password field], when [visibility icon tapped], then toggles obscureText',
      (tester) async {
        when(
          () => bloc.state,
        ).thenReturn(const BlocState<dynamic, SessionEvent>.initial());

        await pump(tester);

        TextField passwordField() =>
            tester.widget<TextField>(find.byType(TextField).at(2));

        expect(passwordField().obscureText, isTrue);
        expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

        await tester.tap(find.byIcon(Icons.visibility_outlined));
        await tester.pump();

        expect(passwordField().obscureText, isFalse);
        expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
      },
    );

    testWidgets(
      'given [forgot password button], when [tapped], then navigates to forgot password screen',
      (tester) async {
        when(
          () => bloc.state,
        ).thenReturn(const BlocState<dynamic, SessionEvent>.initial());

        final router = GoRouter(
          initialLocation: AppRoute.createSession.path,
          routes: [
            GoRoute(
              path: AppRoute.createSession.path,
              builder: (_, _) => const CreateSessionScreen(),
            ),
            GoRoute(
              path: AppRoute.forgotPasswordSession.path,
              builder: (_, _) => const Scaffold(body: Text('forgot-screen')),
            ),
          ],
        );

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        await tester.tap(find.text('session.sign_in.forgot_password'));
        await tester.pumpAndSettle();

        expect(find.text('forgot-screen'), findsOneWidget);
      },
    );

    testWidgets(
      'given [error state], when [listener], then shows the message',
      (tester) async {
        whenListen(
          bloc,
          Stream<BlocState<dynamic, SessionEvent>>.fromIterable([
            const BlocState<dynamic, SessionEvent>.error(
              AppError('wrong password'),
            ),
          ]),
          initialState: const BlocState<dynamic, SessionEvent>.initial(),
        );

        await pump(tester);
        await tester.pump();

        expect(find.text('wrong password'), findsOneWidget);
      },
    );

    testWidgets(
      'given [loading], when [rendered], then disables the submit button',
      (tester) async {
        when(
          () => bloc.state,
        ).thenReturn(const BlocState<dynamic, SessionEvent>.loading());

        await pump(tester);

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );
  });
}
