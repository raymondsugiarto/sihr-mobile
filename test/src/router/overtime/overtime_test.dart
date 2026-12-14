import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/screen/create_overtime_screen.dart';
import 'package:hr_mobile/src/modules/overtime/screen/detail_overtime_screen.dart';
import 'package:hr_mobile/src/modules/overtime/screen/search_overtime_screen.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_bloc.dart';
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_event.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_bloc.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_event.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/overtime/overtime.dart';

class _OvertimeBloc
    extends MockBloc<OvertimeEvent, BlocState<dynamic, OvertimeEvent>>
    implements OvertimeBloc {}

class _SummaryBloc
    extends
        MockBloc<OvertimeSummaryEvent, BlocState<dynamic, OvertimeSummaryEvent>>
    implements OvertimeSummaryBloc {}

class _RuleBloc
    extends MockBloc<OvertimeRuleEvent, BlocState<dynamic, OvertimeRuleEvent>>
    implements OvertimeRuleBloc {}

void stub<E>(MockBloc<E, BlocState<dynamic, E>> bloc) => whenListen(
  bloc,
  Stream<BlocState<dynamic, E>>.empty(),
  initialState: BlocState<dynamic, E>.initial(),
);

void main() {
  setUp(() {
    final overtime = _OvertimeBloc();
    final summary = _SummaryBloc();
    final rule = _RuleBloc();
    stub(overtime);
    stub(summary);
    stub(rule);
    getIt
      ..registerFactory<OvertimeBloc>(() => overtime)
      ..registerFactory<OvertimeSummaryBloc>(() => summary)
      ..registerFactory<OvertimeRuleBloc>(() => rule);
  });

  tearDown(() => getIt.reset());

  group('overtimeRoutes', () {
    Future<void> open(
      WidgetTester tester,
      String location, {
      Object? extra,
    }) async {
      final router = GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(path: '/', builder: (_, _) => const SizedBox()),
          ...overtimeRoutes,
        ],
      );
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      unawaited(router.push<void>(location, extra: extra));
      await tester.pump();
      await tester.pump();
    }

    testWidgets('given [search path], when [opened], then builds the list', (
      tester,
    ) async {
      await open(tester, AppRoute.searchOvertime.path);

      expect(find.byType(SearchOvertimeScreen), findsOneWidget);
    });

    testWidgets('given [create path], when [opened], then builds the form', (
      tester,
    ) async {
      await open(tester, AppRoute.createOvertime.path);

      expect(find.byType(CreateOvertimeScreen), findsOneWidget);
    });

    testWidgets(
      'given [detail path and request], when [opened], then builds it',
      (tester) async {
        await open(
          tester,
          AppRoute.detailOvertime.path,
          extra: OvertimeRequestRes.fake(),
        );

        expect(find.byType(DetailOvertimeScreen), findsOneWidget);
      },
    );

    testWidgets(
      'given [detail path without request], when [opened], then falls back to the list',
      (tester) async {
        await open(tester, AppRoute.detailOvertime.path);

        expect(find.byType(SearchOvertimeScreen), findsOneWidget);
      },
    );
  });
}
