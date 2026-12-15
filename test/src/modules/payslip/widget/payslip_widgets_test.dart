import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/payslip/enum/payslip_run_status.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_detail_res.dart';
import 'package:hr_mobile/src/modules/payslip/model/payslip_res.dart';
import 'package:hr_mobile/src/modules/payslip/widget/payslip_facts_card.dart';
import 'package:hr_mobile/src/modules/payslip/widget/payslip_tile.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(body: child),
    ),
  );

  group('PayslipTile', () {
    testWidgets(
      'given [approved payslip], when [shown], then period, net, status and button semantics',
      (tester) async {
        final handle = tester.ensureSemantics();
        var taps = 0;

        await pump(
          tester,
          PayslipTile(payslip: PayslipRes.fake(), onTap: () => taps++),
        );

        expect(find.textContaining('November 2026'), findsOneWidget);
        expect(find.text('Rp 7.250.000'), findsOneWidget);
        expect(find.text('payslip.status.approved'), findsOneWidget);
        expect(
          find.bySemanticsLabel(RegExp('November 2026.*Rp 7.250.000')),
          findsOneWidget,
        );
        await tester.tap(find.byType(PayslipTile));
        expect(taps, 1);
        handle.dispose();
      },
    );

    testWidgets('given [locked payslip], when [shown], then shows locked', (
      tester,
    ) async {
      await pump(
        tester,
        PayslipTile(
          payslip: PayslipRes.fake()..runStatus = PayslipRunStatus.locked.value,
        ),
      );

      expect(find.text('payslip.status.locked'), findsOneWidget);
    });

    testWidgets('given [unknown status], when [shown], then no chip', (
      tester,
    ) async {
      await pump(
        tester,
        PayslipTile(payslip: PayslipRes.fake()..runStatus = null),
      );

      expect(find.textContaining('payslip.status.'), findsNothing);
    });
  });

  group('PayslipFactsCard', () {
    test('given [days], when [days], then drops a trailing zero', () {
      expect(PayslipFactsCard.days(1), '1');
      expect(PayslipFactsCard.days(1.0), '1');
      expect(PayslipFactsCard.days(1.5), '1.5');
      expect(PayslipFactsCard.days(0), '0');
    });

    testWidgets('given [facts], when [shown], then lists every fact', (
      tester,
    ) async {
      await pump(
        tester,
        SingleChildScrollView(
          child: PayslipFactsCard(payslip: PayslipDetailRes.fake()),
        ),
      );

      expect(find.text('payslip.detail.employed_days'), findsOneWidget);
      expect(find.text('payslip.detail.working_day_basis'), findsOneWidget);
      expect(find.text('payslip.detail.overtime'), findsOneWidget);
      expect(find.text('2h 30m'), findsOneWidget);
      expect(find.text('payslip.detail.unpaid_leave'), findsOneWidget);
      expect(find.text('payslip.detail.absent'), findsOneWidget);
    });
  });
}
