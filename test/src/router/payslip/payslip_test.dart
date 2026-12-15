import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_bloc.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_event.dart';
import 'package:hr_mobile/src/modules/payslip/screen/detail_payslip_screen.dart';
import 'package:hr_mobile/src/modules/payslip/screen/search_payslip_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/payslip/payslip.dart';
import 'package:material_ui/material_ui.dart';

class _Bloc extends MockBloc<PayslipEvent, BlocState<dynamic, PayslipEvent>>
    implements PayslipBloc {}

void main() {
  setUp(() {
    final bloc = _Bloc();
    whenListen(
      bloc,
      const Stream<BlocState<dynamic, PayslipEvent>>.empty(),
      initialState: const BlocState<dynamic, PayslipEvent>.initial(),
    );
    getIt.registerFactory<PayslipBloc>(() => bloc);
  });

  tearDown(() => getIt.reset());

  Future<GoRouter> pump(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const SizedBox()),
        ...payslipRoutes,
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    return router;
  }

  group('payslipRoutes', () {
    testWidgets('given [search path], when [opened], then builds the list', (
      tester,
    ) async {
      final router = await pump(tester);
      unawaited(router.push<void>(AppRoute.searchPayslip.path));
      await tester.pump();
      await tester.pump();

      expect(find.byType(SearchPayslipScreen), findsOneWidget);
    });

    testWidgets(
      'given [detail path with an id], when [opened], then builds the detail',
      (tester) async {
        final router = await pump(tester);
        unawaited(router.push<void>(AppRoute.detailPayslip.path, extra: 'p1'));
        await tester.pump();
        await tester.pump();

        expect(
          tester
              .widget<DetailPayslipScreen>(find.byType(DetailPayslipScreen))
              .id,
          'p1',
        );
      },
    );

    testWidgets(
      'given [detail path without an id], when [opened], then falls back to the list',
      (tester) async {
        final router = await pump(tester);
        unawaited(router.push<void>(AppRoute.detailPayslip.path));
        await tester.pump();
        await tester.pump();

        expect(find.byType(SearchPayslipScreen), findsOneWidget);
        expect(find.byType(DetailPayslipScreen), findsNothing);
      },
    );
  });
}
