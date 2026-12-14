import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/screen/create_leave_screen.dart';
import 'package:hr_mobile/src/modules/leave/screen/detail_leave_screen.dart';
import 'package:hr_mobile/src/modules/leave/screen/search_leave_screen.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_bloc.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_event.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_bloc.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_event.dart';
import 'package:hr_mobile/src/modules/leave_calendar/screen/search_leave_calendar_screen.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_bloc.dart';
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_event.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/leave/leave.dart';

class _LeaveBloc extends MockBloc<LeaveEvent, BlocState<dynamic, LeaveEvent>>
    implements LeaveBloc {}

class _BalanceBloc
    extends MockBloc<LeaveBalanceEvent, BlocState<dynamic, LeaveBalanceEvent>>
    implements LeaveBalanceBloc {}

class _TypeBloc
    extends MockBloc<LeaveTypeEvent, BlocState<dynamic, LeaveTypeEvent>>
    implements LeaveTypeBloc {}

class _CalendarBloc
    extends MockBloc<LeaveCalendarEvent, BlocState<dynamic, LeaveCalendarEvent>>
    implements LeaveCalendarBloc {}

void stub<E>(MockBloc<E, BlocState<dynamic, E>> bloc) => whenListen(
  bloc,
  Stream<BlocState<dynamic, E>>.empty(),
  initialState: BlocState<dynamic, E>.initial(),
);

void main() {
  setUp(() {
    final leave = _LeaveBloc();
    final balance = _BalanceBloc();
    final type = _TypeBloc();
    final calendar = _CalendarBloc();
    stub(leave);
    stub(balance);
    stub(type);
    stub(calendar);
    getIt
      ..registerFactory<LeaveBloc>(() => leave)
      ..registerFactory<LeaveBalanceBloc>(() => balance)
      ..registerFactory<LeaveTypeBloc>(() => type)
      ..registerFactory<LeaveCalendarBloc>(() => calendar);
  });

  tearDown(() => getIt.reset());

  group('leaveRoutes', () {
    Future<GoRouter> open(
      WidgetTester tester,
      String location, {
      Object? extra,
    }) async {
      final router = GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(path: '/', builder: (_, _) => const SizedBox()),
          ...leaveRoutes,
        ],
      );
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      unawaited(router.push<void>(location, extra: extra));
      await tester.pump();
      await tester.pump();
      return router;
    }

    testWidgets('given [search path], when [opened], then builds the list', (
      tester,
    ) async {
      await open(tester, AppRoute.searchLeave.path);

      expect(find.byType(SearchLeaveScreen), findsOneWidget);
    });

    testWidgets('given [create path], when [opened], then builds the form', (
      tester,
    ) async {
      await open(tester, AppRoute.createLeave.path);

      expect(find.byType(CreateLeaveScreen), findsOneWidget);
    });

    testWidgets(
      'given [detail path and request], when [opened], then builds it',
      (tester) async {
        await open(
          tester,
          AppRoute.detailLeave.path,
          extra: LeaveRequestRes.fake(),
        );

        expect(find.byType(DetailLeaveScreen), findsOneWidget);
      },
    );

    testWidgets(
      'given [detail path without request], when [opened], then falls back to the list',
      (tester) async {
        await open(tester, AppRoute.detailLeave.path);

        expect(find.byType(SearchLeaveScreen), findsOneWidget);
      },
    );

    testWidgets(
      'given [calendar path], when [opened], then builds the agenda',
      (tester) async {
        await open(tester, AppRoute.searchLeaveCalendar.path);

        expect(find.byType(SearchLeaveCalendarScreen), findsOneWidget);
      },
    );
  });
}
