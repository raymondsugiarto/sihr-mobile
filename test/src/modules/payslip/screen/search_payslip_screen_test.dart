import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/entity/pagination_meta.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_bloc.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_event.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_filter_req.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:hr_mobile/src/modules/payslip/screen/search_payslip_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockPayslipBloc
    extends MockBloc<PayslipEvent, BlocState<dynamic, PayslipEvent>>
    implements PayslipBloc {}

typedef _State = BlocState<dynamic, PayslipEvent>;

void main() {
  late MockPayslipBloc bloc;
  late StreamController<_State> states;
  final year = DateTime.now().year;

  PayslipRes item(String id, {String period = '2026-11'}) =>
      PayslipRes.fake(id: id, period: period);

  PaginationResult<PayslipRes> page(
    List<PayslipRes> items, {
    int number = 1,
    int totalPages = 1,
  }) => PaginationResult(
    items: items,
    pagination: PaginationMeta(
      page: number,
      pageSize: 20,
      totalItems: items.length,
      totalPages: totalPages,
    ),
  );

  /// The list request for [pageNumber] with the given year filter.
  Matcher listRequest(int pageNumber, {int? yearFilter}) =>
      isA<PayslipEvent>().having(
        (e) => e.mapOrNull(
          findByFilter: (f) => '${f.params.page}/${f.params.year}',
        ),
        'request',
        '$pageNumber/$yearFilter',
      );

  setUpAll(() => registerFallbackValue(const PayslipEvent.findByID(id: 'x')));

  setUp(() {
    bloc = MockPayslipBloc();
    states = StreamController<_State>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    getIt.registerSingleton<PayslipBloc>(bloc);
  });

  tearDown(() async {
    await states.close();
    await getIt.reset();
  });

  Future<GoRouter> pump(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const SearchPayslipScreen()),
        GoRoute(
          path: AppRoute.detailPayslip.path,
          builder: (_, state) => Text('detail:${state.extra}'),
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
    WidgetTester tester,
    PaginationResult<PayslipRes> data, {
    int? yearFilter,
    int pageNumber = 1,
  }) => emit(
    tester,
    BlocState<PaginationResult<PayslipRes>, PayslipEvent>.success(
      data: data,
      event: PayslipEvent.findByFilter(
        params: PayslipFilterReq(year: yearFilter, page: pageNumber),
      ),
    ),
  );

  group('SearchPayslipScreen', () {
    testWidgets(
      'given [screen], when [opened], then shows loading and requests page 1',
      (tester) async {
        await pump(tester);

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        verify(() => bloc.add(any(that: listRequest(1)))).called(1);
      },
    );

    testWidgets(
      'given [payslips], when [loaded], then lists period and take-home pay',
      (tester) async {
        await pump(tester);

        await loaded(tester, page([item('a'), item('b', period: '2026-10')]));

        expect(find.text('Rp 7.250.000'), findsNWidgets(2));
        expect(find.textContaining('November'), findsOneWidget);
        expect(find.textContaining('October'), findsOneWidget);
      },
    );

    testWidgets(
      'given [no payslips], when [loaded], then shows the empty state',
      (tester) async {
        await pump(tester);

        await loaded(tester, page([]));

        expect(find.text('payslip.search.empty'), findsOneWidget);
      },
    );

    testWidgets(
      'given [load error], when [no items], then shows the error screen and retries',
      (tester) async {
        await pump(tester);

        await emit(tester, const _State.error(AppError('boom')));
        expect(find.text('boom'), findsOneWidget);

        await tester.tap(find.text('common.retry'));
        await tester.pump();

        verify(() => bloc.add(any(that: listRequest(1)))).called(2);
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );

    testWidgets(
      'given [a year chip], when [selected], then reloads that year and shows its empty text',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a')]));

        await tester.tap(find.byKey(ValueKey('payslip-year-${year - 1}')));
        await tester.pump();

        verify(
          () => bloc.add(any(that: listRequest(1, yearFilter: year - 1))),
        ).called(1);
        expect(find.text('Rp 7.250.000'), findsNothing);

        await loaded(tester, page([]), yearFilter: year - 1);
        expect(find.text('payslip.search.empty_year'), findsOneWidget);

        await tester.tap(find.byKey(ValueKey('payslip-year-${year - 1}')));
        await tester.pump();
        verifyNever(
          () => bloc.add(any(that: listRequest(1, yearFilter: year - 1))),
        );
      },
    );

    testWidgets(
      'given [late response for the old year], when [listener], then ignores it',
      (tester) async {
        await pump(tester);
        await tester.tap(find.byKey(ValueKey('payslip-year-$year')));
        await tester.pump();

        await loaded(tester, page([item('stale')]));

        expect(find.text('Rp 7.250.000'), findsNothing);
      },
    );

    testWidgets(
      'given [a payslip], when [tapped], then opens the detail with its id',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('p-42')]));

        await tester.tap(find.text('Rp 7.250.000'));
        await tester.pumpAndSettle();

        expect(find.text('detail:p-42'), findsOneWidget);
      },
    );

    testWidgets(
      'given [pull to refresh], when [dragged], then reloads page 1',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a')]));

        await tester.fling(
          find.byType(ListView).last,
          const Offset(0, 400),
          1000,
        );
        await tester.pumpAndSettle();

        verify(() => bloc.add(any(that: listRequest(1)))).called(2);
      },
    );

    testWidgets(
      'given [more pages], when [scrolled to the end], then loads the next page and appends',
      (tester) async {
        await pump(tester);
        final first = [for (var i = 0; i < 20; i++) item('n$i')];
        await loaded(tester, page(first, totalPages: 2));

        await tester.drag(find.byType(ListView).last, const Offset(0, -6000));
        await tester.pump();
        verify(() => bloc.add(any(that: listRequest(2)))).called(1);
        await tester.drag(find.byType(ListView).last, const Offset(0, -300));
        await tester.pump();
        expect(find.byType(CircularProgressIndicator), findsOneWidget);

        await loaded(
          tester,
          page([item('last', period: '2025-01')], number: 2, totalPages: 2),
          pageNumber: 2,
        );
        await tester.drag(find.byType(ListView).last, const Offset(0, -6000));
        await tester.pump();

        expect(find.textContaining('January'), findsOneWidget);
        verifyNever(() => bloc.add(any(that: listRequest(3))));
      },
    );

    testWidgets(
      'given [next page fails], when [error], then keeps the list and shows a message',
      (tester) async {
        await pump(tester);
        final first = [for (var i = 0; i < 20; i++) item('n$i')];
        await loaded(tester, page(first, totalPages: 2));
        await tester.drag(find.byType(ListView).last, const Offset(0, -6000));
        await tester.pump();

        await emit(tester, const _State.error(AppError('page failed')));

        expect(find.text('page failed'), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);
      },
    );

    testWidgets('given [out-of-order page], when [listener], then ignores it', (
      tester,
    ) async {
      await pump(tester);
      await loaded(tester, page([item('a')], totalPages: 3));

      await loaded(
        tester,
        page([item('skipped', period: '2025-01')], number: 3, totalPages: 3),
        pageNumber: 3,
      );

      expect(find.textContaining('January'), findsNothing);
    });

    testWidgets('given [other state], when [listener], then ignores it', (
      tester,
    ) async {
      await pump(tester);
      await loaded(tester, page([item('a')]));

      await emit(tester, const _State.loading());
      await emit(
        tester,
        const BlocState<int, PayslipEvent>.success(
          data: 1,
          event: PayslipEvent.findByID(id: 'x'),
        ),
      );

      expect(find.text('Rp 7.250.000'), findsOneWidget);
    });
  });
}
