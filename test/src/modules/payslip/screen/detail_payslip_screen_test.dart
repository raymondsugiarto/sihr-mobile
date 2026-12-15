import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_bloc.dart';
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_event.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_download_dto.dart';
import 'package:hr_mobile/src/modules/payslip/screen/detail_payslip_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockPayslipBloc
    extends MockBloc<PayslipEvent, BlocState<dynamic, PayslipEvent>>
    implements PayslipBloc {}

typedef _State = BlocState<dynamic, PayslipEvent>;

void main() {
  late MockPayslipBloc bloc;
  late StreamController<_State> states;
  final detail = PayslipDetailRes.fake(id: 'p1');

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

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: const DetailPayslipScreen(id: 'p1'),
    ),
  );

  Future<void> emit(WidgetTester tester, _State state) async {
    states.add(state);
    await tester.pump();
  }

  Future<void> loaded(WidgetTester tester) => emit(
    tester,
    BlocState<PayslipDetailRes, PayslipEvent>.success(
      data: detail,
      event: const PayslipEvent.findByID(id: 'p1'),
    ),
  );

  Future<void> downloadScroll(WidgetTester tester) => tester.scrollUntilVisible(
    find.text('payslip.detail.download'),
    300,
    scrollable: find.byType(Scrollable).first,
  );

  group('DetailPayslipScreen', () {
    testWidgets(
      'given [screen], when [opened], then shows loading and requests the payslip',
      (tester) async {
        await pump(tester);

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        verify(() => bloc.add(const PayslipEvent.findByID(id: 'p1'))).called(1);
      },
    );

    testWidgets(
      'given [payslip], when [loaded], then shows header, sections, totals and facts',
      (tester) async {
        await pump(tester);

        await loaded(tester);

        expect(find.textContaining('November 2026'), findsOneWidget);
        expect(find.text('PT Acme Indonesia'), findsOneWidget);
        expect(find.text('Budi Santoso - EMP-001'), findsOneWidget);
        expect(
          tester.widget<Text>(find.byKey(const ValueKey('payslip-net'))).data,
          'Rp 7.250.000',
        );
        expect(find.text('payslip.detail.earnings'), findsOneWidget);
        expect(find.text('Transport allowance'), findsOneWidget);
        expect(find.text('Rp 8.500.000'), findsNWidgets(2));
        expect(find.text('payslip.detail.gross'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('payslip.detail.total_deductions'),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('payslip.detail.deductions'), findsOneWidget);
        expect(find.text('BPJS'), findsOneWidget);
        expect(find.text('Rp 1.250.000'), findsNWidgets(2));
        await downloadScroll(tester);
        expect(find.text('payslip.detail.facts'), findsOneWidget);
        expect(find.text('payslip.detail.employed_days'), findsOneWidget);
        expect(find.text('2h 30m'), findsOneWidget);
        expect(find.text('payslip.detail.download'), findsOneWidget);
      },
    );

    testWidgets(
      'given [no company, employee or lines], when [loaded], then still renders',
      (tester) async {
        await pump(tester);

        await emit(
          tester,
          BlocState<PayslipDetailRes, PayslipEvent>.success(
            data: PayslipDetailRes(
              id: 'p1',
              period: 'bad',
              gross: 0,
              totalDeductions: 0,
              net: 0,
              companyName: '',
              employeeName: '',
              employeeNumber: '',
            ),
            event: const PayslipEvent.findByID(id: 'p1'),
          ),
        );

        expect(find.text('Rp 0'), findsWidgets);
        expect(find.text('bad'), findsOneWidget);
      },
    );

    testWidgets(
      'given [load error], when [error], then shows the error screen and retries',
      (tester) async {
        await pump(tester);

        await emit(tester, const _State.error(AppError('not found')));
        expect(find.text('not found'), findsOneWidget);

        await tester.tap(find.text('common.retry'));
        await tester.pump();

        verify(() => bloc.add(const PayslipEvent.findByID(id: 'p1'))).called(2);
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );

    testWidgets(
      'given [loaded payslip], when [Download PDF tapped], then requests the download and shows progress',
      (tester) async {
        await pump(tester);
        await loaded(tester);
        await downloadScroll(tester);

        await tester.tap(find.text('payslip.detail.download'));
        await tester.pump();

        final event =
            verify(
                  () => bloc.add(captureAny(that: isA<PayslipEvent>())),
                ).captured.last
                as PayslipEvent;
        expect(
          event,
          const PayslipEvent.download(
            id: 'p1',
            data: PayslipDownloadDto(period: '2026-11'),
          ),
        );
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );

    testWidgets(
      'given [download running], when [it succeeds], then the button is enabled again',
      (tester) async {
        await pump(tester);
        await loaded(tester);
        await downloadScroll(tester);
        await tester.tap(find.text('payslip.detail.download'));
        await tester.pump();

        await emit(
          tester,
          BlocState<void, PayslipEvent>.success(
            event: PayslipEvent.download(
              id: 'p1',
              data: PayslipDownloadDto.fake(),
            ),
          ),
        );

        expect(find.byType(CircularProgressIndicator), findsNothing);
        expect(find.text('payslip.detail.download'), findsOneWidget);
      },
    );

    testWidgets(
      'given [download running], when [it fails], then keeps the payslip and shows the error',
      (tester) async {
        await pump(tester);
        await loaded(tester);
        await downloadScroll(tester);
        await tester.tap(find.text('payslip.detail.download'));
        await tester.pump();

        await emit(tester, const _State.error(AppError('no pdf')));
        await tester.pump();

        expect(find.text('no pdf'), findsOneWidget);
        expect(find.text('payslip.detail.download'), findsOneWidget);
      },
    );

    testWidgets('given [other state], when [listener], then ignores it', (
      tester,
    ) async {
      await pump(tester);

      await emit(tester, const _State.loading());
      await emit(
        tester,
        const BlocState<int, PayslipEvent>.success(
          data: 1,
          event: PayslipEvent.findByID(id: 'p1'),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
