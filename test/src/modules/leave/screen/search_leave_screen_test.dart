import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/entity/pagination_meta.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart';
import 'package:hr_mobile/src/modules/leave/bloc/leave_event.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/screen/search_leave_screen.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_bloc.dart';
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_event.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_balance/model/leave_balance_res.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:mocktail/mocktail.dart';

class MockLeaveBloc extends MockBloc<LeaveEvent, BlocState<dynamic, LeaveEvent>>
    implements LeaveBloc {}

class MockLeaveBalanceBloc
    extends MockBloc<LeaveBalanceEvent, BlocState<dynamic, LeaveBalanceEvent>>
    implements LeaveBalanceBloc {}

typedef _State = BlocState<dynamic, LeaveEvent>;
typedef _BalanceState = BlocState<dynamic, LeaveBalanceEvent>;

void main() {
  late MockLeaveBloc bloc;
  late MockLeaveBalanceBloc balanceBloc;
  late StreamController<_State> states;
  late StreamController<_BalanceState> balanceStates;
  final today = DateTime(2026, 11, 15);
  final request = LeaveRequestRes.fake();
  final filterEvent = isA<LeaveEvent>();

  PaginationResult<LeaveRequestRes> page(List<LeaveRequestRes> items) =>
      PaginationResult(
        items: items,
        pagination: PaginationMeta(
          page: 1,
          pageSize: 100,
          totalItems: items.length,
          totalPages: 1,
        ),
      );

  setUpAll(() {
    registerFallbackValue(const LeaveEvent.cancel(id: 'x'));
    registerFallbackValue(
      LeaveBalanceEvent.findByFilter(params: LeaveBalanceFilterReq()),
    );
  });

  setUp(() {
    bloc = MockLeaveBloc();
    balanceBloc = MockLeaveBalanceBloc();
    states = StreamController<_State>();
    balanceStates = StreamController<_BalanceState>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    whenListen(
      balanceBloc,
      balanceStates.stream,
      initialState: const _BalanceState.initial(),
    );
    getIt.registerSingleton<LeaveBloc>(bloc);
    getIt.registerSingleton<LeaveBalanceBloc>(balanceBloc);
  });

  tearDown(() async {
    await states.close();
    await balanceStates.close();
    await getIt.reset();
  });

  Future<GoRouter> pump(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => SearchLeaveScreen(today: today),
        ),
        GoRoute(
          path: AppRoute.createLeave.path,
          builder: (_, _) => const Scaffold(body: Text('create-page')),
        ),
        GoRoute(
          path: AppRoute.detailLeave.path,
          builder: (ctx, s) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text('detail-${(s.extra as LeaveRequestRes).id}'),
            ),
          ),
        ),
        GoRoute(
          path: AppRoute.searchLeaveCalendar.path,
          builder: (_, _) => const Scaffold(body: Text('calendar-page')),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
    );
    return router;
  }

  Future<void> emit(WidgetTester tester, _State state) async {
    states.add(state);
    await tester.pump();
  }

  Future<void> loaded(
    WidgetTester tester, {
    List<LeaveRequestRes>? items,
    List<LeaveBalanceRes>? balances,
  }) async {
    balanceStates.add(
      BlocState<List<LeaveBalanceRes>, LeaveBalanceEvent>.success(
        data: balances ?? [LeaveBalanceRes.fake()],
        event: LeaveBalanceEvent.findByFilter(params: LeaveBalanceFilterReq()),
      ),
    );
    await emit(
      tester,
      BlocState<PaginationResult<LeaveRequestRes>, LeaveEvent>.success(
        data: page(items ?? [request]),
        event: LeaveEvent.findByFilter(params: LeaveRequestFilterReq()),
      ),
    );
  }

  int loadCount() => verify(() => bloc.add(any(that: filterEvent))).callCount;

  group('SearchLeaveScreen', () {
    testWidgets('given [opened], when [first load], then requests the month', (
      tester,
    ) async {
      await pump(tester);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      verify(
        () => bloc.add(
          any(
            that: isA<LeaveEvent>().having(
              (e) => e.mapOrNull(
                findByFilter: (f) =>
                    '${f.params.startDate}/${f.params.endDate}',
              ),
              'range',
              '2026-11-01/2026-11-30',
            ),
          ),
        ),
      ).called(1);
      verify(
        () => balanceBloc.add(
          any(
            that: isA<LeaveBalanceEvent>().having(
              (e) => e.mapOrNull(findByFilter: (f) => f.params.year),
              'year',
              2026,
            ),
          ),
        ),
      ).called(1);
    });

    testWidgets(
      'given [balances and requests], when [loaded], then shows both with status',
      (tester) async {
        await pump(tester);
        await loaded(tester);

        expect(find.text('leave.search.balances'), findsOneWidget);
        expect(find.text('Annual leave'), findsNWidgets(2));
        expect(find.text('leave.balance.remaining'), findsOneWidget);
        expect(find.text('approval.pending'), findsOneWidget);
      },
    );

    testWidgets(
      'given [nothing yet], when [loaded empty], then shows both empty hints',
      (tester) async {
        await pump(tester);
        await loaded(tester, items: [], balances: []);

        expect(find.text('leave.search.no_balances'), findsOneWidget);
        expect(find.text('leave.search.empty'), findsOneWidget);
      },
    );

    testWidgets('given [month switch], when [previous tapped], then reloads', (
      tester,
    ) async {
      await pump(tester);
      await loaded(tester);

      await tester.tap(find.byIcon(Icons.chevron_left));
      await tester.pump();

      verify(
        () => bloc.add(
          any(
            that: isA<LeaveEvent>().having(
              (e) => e.mapOrNull(findByFilter: (f) => f.params.startDate),
              'start',
              '2026-10-01',
            ),
          ),
        ),
      ).called(1);
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pump();
      verify(
        () => bloc.add(
          any(
            that: isA<LeaveEvent>().having(
              (e) => e.mapOrNull(findByFilter: (f) => f.params.startDate),
              'start',
              '2026-11-01',
            ),
          ),
        ),
      ).called(2);
    });

    testWidgets('given [pull to refresh], when [dragged], then reloads', (
      tester,
    ) async {
      await pump(tester);
      await loaded(tester);

      await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
      await tester.pumpAndSettle();

      expect(loadCount(), 2);
    });

    testWidgets('given [load error without data], when [shown], then retries', (
      tester,
    ) async {
      await pump(tester);
      await emit(tester, const _State.error(AppError('boom')));

      expect(find.text('boom'), findsOneWidget);
      await tester.tap(find.text('common.retry'));
      await tester.pump();

      expect(loadCount(), 2);
    });

    testWidgets('given [balance error], when [shown], then shows a snackbar', (
      tester,
    ) async {
      await pump(tester);
      await loaded(tester);
      balanceStates.add(const _BalanceState.error(AppError('no balances')));
      await tester.pump();

      expect(find.text('no balances'), findsOneWidget);
    });

    testWidgets('given [new request], when [created], then reloads the list', (
      tester,
    ) async {
      final router = await pump(tester);
      await loaded(tester);

      await tester.tap(find.text('leave.search.new'));
      await tester.pumpAndSettle();
      expect(find.text('create-page'), findsOneWidget);
      router.pop(true);
      await tester.pumpAndSettle();

      expect(loadCount(), 2);
    });

    testWidgets(
      'given [new request], when [dismissed without creating], then does not reload',
      (tester) async {
        final router = await pump(tester);
        await loaded(tester);

        await tester.tap(find.text('leave.search.new'));
        await tester.pumpAndSettle();
        router.pop();
        await tester.pumpAndSettle();

        expect(loadCount(), 1);
      },
    );

    testWidgets('given [a request], when [tapped], then opens its detail', (
      tester,
    ) async {
      await pump(tester);
      await loaded(tester);

      await tester.tap(find.text('approval.pending'));
      await tester.pumpAndSettle();
      expect(find.text('detail-${request.id}'), findsOneWidget);
      await tester.tap(find.text('detail-${request.id}'));
      await tester.pumpAndSettle();

      expect(loadCount(), 2);
    });

    testWidgets(
      'given [calendar action], when [tapped], then opens the calendar',
      (tester) async {
        await pump(tester);
        await loaded(tester);

        await tester.tap(find.byIcon(Icons.calendar_month_outlined));
        await tester.pumpAndSettle();

        expect(find.text('calendar-page'), findsOneWidget);
      },
    );
  });
}
