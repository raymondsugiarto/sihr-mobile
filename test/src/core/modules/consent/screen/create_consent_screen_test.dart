import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_bloc.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_event.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_res.dart';
import 'package:hr_mobile/src/core/modules/consent/screen/create_consent_screen.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockConsentBloc
    extends MockBloc<ConsentEvent, BlocState<dynamic, ConsentEvent>>
    implements ConsentBloc {}

typedef _State = BlocState<dynamic, ConsentEvent>;

void main() {
  late MockConsentBloc bloc;
  late StreamController<_State> states;
  bool? result;

  setUpAll(() => registerFallbackValue(const ConsentEvent.accept()));

  setUp(() {
    result = null;
    bloc = MockConsentBloc();
    states = StreamController<_State>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    getIt.registerSingleton<ConsentBloc>(bloc);
  });

  tearDown(() async {
    await states.close();
    await getIt.reset();
  });

  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (ctx, _) => Scaffold(
            body: TextButton(
              onPressed: () async => result = await ctx.push<bool>('/consent'),
              child: const Text('open'),
            ),
          ),
        ),
        GoRoute(
          path: '/consent',
          builder: (_, _) => const CreateConsentScreen(),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  group('CreateConsentScreen', () {
    testWidgets(
      'given [screen], when [opened], then explains the use of location and shows the policy link text',
      (tester) async {
        await pump(tester);

        expect(find.text('consent.location.title'), findsOneWidget);
        expect(find.text('consent.location.point_moment'), findsOneWidget);
        expect(find.text('consent.location.point_foreground'), findsOneWidget);
        expect(find.text('consent.location.point_no_tracking'), findsOneWidget);
        expect(find.text('consent.location.point_no_ads'), findsOneWidget);
        expect(
          find.text('https://sihr.b8space.com/privacy-policy'),
          findsOneWidget,
        );
        expect(
          find.bySemanticsLabel(RegExp('consent.location.policy_link')),
          findsOneWidget,
        );
      },
    );

    testWidgets('given [screen], when [Accept tapped], then sends accept', (
      tester,
    ) async {
      await pump(tester);

      await tester.tap(find.text('consent.location.accept'));

      verify(() => bloc.add(const ConsentEvent.accept())).called(1);
    });

    testWidgets('given [accepted], when [success], then pops true', (
      tester,
    ) async {
      await pump(tester);

      states.add(
        BlocState<ConsentRes, ConsentEvent>.success(
          data: ConsentRes.fake(),
          event: const ConsentEvent.accept(),
        ),
      );
      await tester.pumpAndSettle();

      expect(result, isTrue);
      expect(find.byType(CreateConsentScreen), findsNothing);
    });

    testWidgets('given [Not now], when [tapped], then pops false', (
      tester,
    ) async {
      await pump(tester);

      await tester.tap(find.text('consent.location.decline'));
      await tester.pumpAndSettle();

      expect(result, isFalse);
    });

    testWidgets('given [system back], when [pressed], then pops false', (
      tester,
    ) async {
      await pump(tester);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(result, isFalse);
    });

    testWidgets(
      'given [error], when [listener], then shows the message and stays',
      (tester) async {
        tester.view.physicalSize = const Size(800, 2400);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: const CreateConsentScreen(),
          ),
        );

        states.add(const _State.error(AppError('no network')));
        await tester.pump();

        expect(find.text('no network'), findsOneWidget);
        expect(find.byType(CreateConsentScreen), findsOneWidget);
      },
    );
  });
}
