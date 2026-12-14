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
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart';
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_event.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/screen/search_overtime_screen.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_bloc.dart';
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_event.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime_summary/model/overtime_summary_res.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:mocktail/mocktail.dart';

class MockOvertimeBloc
    extends MockBloc<OvertimeEvent, BlocState<dynamic, OvertimeEvent>>
    implements OvertimeBloc {}

class MockOvertimeSummaryBloc
    extends
        MockBloc<OvertimeSummaryEvent, BlocState<dynamic, OvertimeSummaryEvent>>
    implements OvertimeSummaryBloc {}

typedef _State = BlocState<dynamic, OvertimeEvent>;
typedef _SummaryState = BlocState<dynamic, OvertimeSummaryEvent>;

void main() {
  late MockOvertimeBloc bloc;
  late MockOvertimeSummaryBloc summaryBloc;
  late StreamController<_State> states;
  late StreamController<_SummaryState> summaryStates;
  final today = DateTime(2026, 11, 15);
  final request = OvertimeRequestRes.fake();
  final filterEvent = isA<OvertimeEvent>();

  PaginationResult<OvertimeRequestRes> page(List<OvertimeRequestRes> items) =>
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
    registerFallbackValue(const OvertimeEvent.cancel(id: 'x'));
    registerFallbackValue(
      OvertimeSummaryEvent.findByFilter(params: OvertimeSummaryFilterReq()),
    );
  });

  setUp(() {
    bloc = MockOvertimeBloc();
    summaryBloc = MockOvertimeSummaryBloc();
    states = StreamController<_State>();
    summaryStates = StreamController<_SummaryState>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    whenListen(
      summaryBloc,
      summaryStates.stream,
      initialState: const _SummaryState.initial(),
    );
    getIt.registerSingleton<OvertimeBloc>(bloc);
    getIt.registerSingleton<OvertimeSummaryBloc>(summaryBloc);
  });

  tearDown(() async {
    await states.close();
    await summaryStates.close();
    await getIt.reset();
  });

  Future<GoRouter> pump(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => SearchOvertimeScreen(today: today),
        ),
        GoRoute(
          path: AppRoute.createOvertime.path,
          builder: (_, _) => const Scaffold(body: Text('create-page')),
        ),
        GoRoute(
          path: AppRoute.detailOvertime.path,
          builder: (ctx, s) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text('detail-${(s.extra as OvertimeRequestRes).id}'),
            ),
          ),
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
    List<OvertimeRequestRes>? items,
    bool withSummary = true,
  }) async {
    if (withSummary) {
      summaryStates.add(
        BlocState<OvertimeSummaryRes, OvertimeSummaryEvent>.success(
          data: OvertimeSummaryRes.fake(),
          event: OvertimeSummaryEvent.findByFilter(
            params: OvertimeSummaryFilterReq(),
          ),
        ),
      );
    }
    await emit(
      tester,
      BlocState<PaginationResult<OvertimeRequestRes>, OvertimeEvent>.success(
        data: page(items ?? [request]),
        event: OvertimeEvent.findByFilter(params: OvertimeRequestFilterReq()),
      ),
    );
  }

  int loadCount() => verify(() => bloc.add(any(that: filterEvent))).callCount;

  group('SearchOvertimeScreen', () {
    testWidgets(
      'given [opened], when [first load], then requests the month and its summary',
      (tester) async {
        await pump(tester);

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        verify(
          () => bloc.add(
            any(
              that: isA<OvertimeEvent>().having(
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
          () => summaryBloc.add(
            any(
              that: isA<OvertimeSummaryEvent>().having(
                (e) => e.mapOrNull(findByFilter: (f) => f.params.month),
                'month',
                '2026-11',
              ),
            ),
          ),
        ).called(1);
      },
    );

    testWidgets(
      'given [summary and requests], when [loaded], then shows the h:mm total and the rows',
      (tester) async {
        await pump(tester);
        await loaded(tester);

        expect(find.text('overtime.search.summary_title'), findsOneWidget);
        expect(find.text('3'), findsOneWidget);
        expect(find.text('6:15'), findsOneWidget);
        expect(find.text('approval.pending'), findsOneWidget);
        expect(find.text('overtime.source.request'), findsOneWidget);
      },
    );

    testWidgets(
      'given [summary not loaded], when [requests loaded], then shows zero totals',
      (tester) async {
        await pump(tester);
        await loaded(tester, withSummary: false);

        expect(find.text('0:00'), findsOneWidget);
      },
    );

    testWidgets(
      'given [no requests], when [loaded], then shows the empty hint',
      (tester) async {
        await pump(tester);
        await loaded(tester, items: []);

        expect(find.text('overtime.search.empty'), findsOneWidget);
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
            that: isA<OvertimeEvent>().having(
              (e) => e.mapOrNull(findByFilter: (f) => f.params.startDate),
              'start',
              '2026-10-01',
            ),
          ),
        ),
      ).called(1);
      verify(
        () => summaryBloc.add(
          any(
            that: isA<OvertimeSummaryEvent>().having(
              (e) => e.mapOrNull(findByFilter: (f) => f.params.month),
              'month',
              '2026-10',
            ),
          ),
        ),
      ).called(1);
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pump();
      verify(
        () => bloc.add(
          any(
            that: isA<OvertimeEvent>().having(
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

    testWidgets(
      'given [data loaded then error], when [refresh fails], then keeps the list',
      (tester) async {
        await pump(tester);
        await loaded(tester);

        await emit(tester, const _State.error(AppError('refresh failed')));

        expect(find.text('approval.pending'), findsOneWidget);
      },
    );

    testWidgets('given [summary error], when [shown], then shows a snackbar', (
      tester,
    ) async {
      await pump(tester);
      await loaded(tester);
      summaryStates.add(const _SummaryState.error(AppError('no summary')));
      await tester.pump();

      expect(find.text('no summary'), findsOneWidget);
    });

    testWidgets(
      'given [unexpected payloads], when [success], then ignores them',
      (tester) async {
        await pump(tester);
        summaryStates.add(
          BlocState<void, OvertimeSummaryEvent>.success(
            event: OvertimeSummaryEvent.findByFilter(
              params: OvertimeSummaryFilterReq(),
            ),
          ),
        );
        await emit(
          tester,
          const BlocState<void, OvertimeEvent>.success(
            event: OvertimeEvent.cancel(id: 'o1'),
          ),
        );

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );

    testWidgets('given [new entry], when [created], then reloads the list', (
      tester,
    ) async {
      final router = await pump(tester);
      await loaded(tester);

      await tester.tap(find.text('overtime.search.new'));
      await tester.pumpAndSettle();
      expect(find.text('create-page'), findsOneWidget);
      router.pop(true);
      await tester.pumpAndSettle();

      expect(loadCount(), 2);
    });

    testWidgets(
      'given [new entry], when [dismissed without creating], then does not reload',
      (tester) async {
        final router = await pump(tester);
        await loaded(tester);

        await tester.tap(find.text('overtime.search.new'));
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
  });
}
