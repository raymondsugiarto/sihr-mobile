import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_bloc.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_event.dart';
import 'package:hr_mobile/src/core/modules/consent/screen/create_consent_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/consent/consent.dart';
import 'package:material_ui/material_ui.dart';

class _Bloc extends MockBloc<ConsentEvent, BlocState<dynamic, ConsentEvent>>
    implements ConsentBloc {}

void main() {
  setUp(() {
    final bloc = _Bloc();
    whenListen(
      bloc,
      const Stream<BlocState<dynamic, ConsentEvent>>.empty(),
      initialState: const BlocState<dynamic, ConsentEvent>.initial(),
    );
    getIt.registerFactory<ConsentBloc>(() => bloc);
  });

  tearDown(() => getIt.reset());

  group('consentRoutes', () {
    testWidgets(
      'given [create path], when [opened], then builds the consent screen',
      (tester) async {
        final router = GoRouter(
          routes: [
            GoRoute(path: '/', builder: (_, _) => const SizedBox()),
            ...consentRoutes,
          ],
        );
        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        unawaited(router.push<void>(AppRoute.createConsent.path));
        await tester.pump();
        await tester.pump();

        expect(find.byType(CreateConsentScreen), findsOneWidget);
      },
    );
  });
}
