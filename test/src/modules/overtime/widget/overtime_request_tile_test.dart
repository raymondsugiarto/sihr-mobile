import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/widget/overtime_request_tile.dart';

void main() {
  Future<void> pump(WidgetTester tester, OvertimeRequestRes request) =>
      tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: OvertimeRequestTile(request: request)),
        ),
      );

  group('OvertimeRequestTile', () {
    testWidgets(
      'given [same-day request], when [shown], then shows source, status and range',
      (tester) async {
        await pump(tester, OvertimeRequestRes.fake());

        expect(find.text('overtime.source.request'), findsOneWidget);
        expect(find.text('approval.pending'), findsOneWidget);
        expect(find.text('18:00 - 20:10'), findsOneWidget);
        expect(
          find.text('overtime.tile.requested - overtime.tile.paid'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'given [cross-midnight claim], when [shown], then marks the next day',
      (tester) async {
        await pump(
          tester,
          OvertimeRequestRes.fake()
            ..source = 'claim'
            ..crossesMidnight = true
            ..startTime = '23:00'
            ..endTime = '01:00',
        );

        expect(find.text('overtime.source.claim'), findsOneWidget);
        expect(
          find.text('23:00 - 01:00 overtime.tile.next_day'),
          findsOneWidget,
        );
      },
    );

    testWidgets('given [unknown source], when [shown], then hides the chip', (
      tester,
    ) async {
      await pump(tester, OvertimeRequestRes.fake()..source = 'weird');

      expect(find.text('overtime.source.request'), findsNothing);
      expect(find.text('overtime.source.claim'), findsNothing);
    });
  });
}
