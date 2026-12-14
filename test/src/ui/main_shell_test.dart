import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_bloc.dart';
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_event.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/ui/main_shell.dart';

class _ConsentBloc
    extends MockBloc<ConsentEvent, BlocState<dynamic, ConsentEvent>>
    implements ConsentBloc {}

void main() {
  setUp(() {
    final bloc = _ConsentBloc();
    whenListen(
      bloc,
      const Stream<BlocState<dynamic, ConsentEvent>>.empty(),
      initialState: const BlocState<dynamic, ConsentEvent>.initial(),
    );
    getIt.registerSingleton<ConsentBloc>(bloc);
  });

  tearDown(() async => getIt.reset());

  group('MainShell', () {
    testWidgets(
      'given [four branches], when [destination tapped], then renders active icon and switches branch',
      (tester) async {
        final router = GoRouter(
          initialLocation: AppRoute.clockAttendance.path,
          routes: [
            StatefulShellRoute.indexedStack(
              builder: (_, _, shell) => MainShell(navigationShell: shell),
              branches: [
                for (final tab in MainShell.tabs)
                  StatefulShellBranch(
                    routes: [
                      GoRoute(
                        path: tab.path,
                        builder: (_, _) =>
                            Scaffold(body: Text('page:${tab.name}')),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
        );

        expect(find.text('page:clockAttendance'), findsOneWidget);
        expect(find.byType(NavigationBar), findsOneWidget);

        await tester.tap(find.text(AppRoute.searchRoster.title));
        await tester.pumpAndSettle();

        expect(find.text('page:searchRoster'), findsOneWidget);
        expect(find.byIcon(Icons.calendar_month), findsOneWidget);
      },
    );
  });
}
