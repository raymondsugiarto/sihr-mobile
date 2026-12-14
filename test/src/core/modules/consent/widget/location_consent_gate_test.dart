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
import 'package:hr_mobile/src/core/modules/consent/widget/location_consent_gate.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockConsentBloc
    extends MockBloc<ConsentEvent, BlocState<dynamic, ConsentEvent>>
    implements ConsentBloc {}

typedef _State = BlocState<dynamic, ConsentEvent>;

void main() {
  late MockConsentBloc bloc;
  late StreamController<_State> states;

  setUpAll(() => registerFallbackValue(const ConsentEvent.check()));

  setUp(() {
    bloc = MockConsentBloc();
    states = StreamController<_State>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    getIt.registerSingleton<ConsentBloc>(bloc);
  });

  tearDown(() async {
    await states.close();
    await getIt.reset();
  });

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    MaterialApp.router(
      routerConfig: GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) =>
                const LocationConsentGate(child: Scaffold(body: Text('home'))),
          ),
          GoRoute(
            path: AppRoute.createConsent.path,
            builder: (_, _) => const Scaffold(body: Text('consent-page')),
          ),
        ],
      ),
    ),
  );

  group('LocationConsentGate', () {
    testWidgets(
      'given [signed in], when [shown], then checks the consent once',
      (tester) async {
        await pump(tester);

        expect(find.text('home'), findsOneWidget);
        verify(() => bloc.add(const ConsentEvent.check())).called(1);
      },
    );

    testWidgets(
      'given [no consent yet], when [check result false], then opens the consent screen',
      (tester) async {
        await pump(tester);

        states.add(
          const BlocState<bool, ConsentEvent>.success(
            data: false,
            event: ConsentEvent.check(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('consent-page'), findsOneWidget);
      },
    );

    testWidgets(
      'given [consent given], when [check result true], then stays on the page',
      (tester) async {
        await pump(tester);

        states.add(
          const BlocState<bool, ConsentEvent>.success(
            data: true,
            event: ConsentEvent.check(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('consent-page'), findsNothing);
      },
    );

    testWidgets(
      'given [accept success], when [listener], then does not open the screen again',
      (tester) async {
        await pump(tester);

        states.add(
          BlocState<ConsentRes, ConsentEvent>.success(
            data: ConsentRes.fake(),
            event: const ConsentEvent.accept(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('consent-page'), findsNothing);
      },
    );

    testWidgets('given [check fails], when [error], then stays silent', (
      tester,
    ) async {
      await pump(tester);

      states.add(const _State.error(AppError('offline')));
      await tester.pumpAndSettle();

      expect(find.text('consent-page'), findsNothing);
      expect(find.text('home'), findsOneWidget);
    });
  });
}
