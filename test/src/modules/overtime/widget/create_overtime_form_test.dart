import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime/widget/create_overtime_form.dart';
import 'package:hr_mobile/src/modules/overtime_rule/model/overtime_rule_res.dart';

void main() {
  final today = DateTime(2026, 11, 30);
  late List<OvertimeRequestCreateReq> sent;

  setUp(() => sent = []);

  Future<void> pump(
    WidgetTester tester, {
    bool isLoading = false,
    OvertimeRuleRes? rule,
  }) async {
    await tester.binding.setSurfaceSize(const Size(420, 1800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: CreateOvertimeForm(
            today: today,
            isLoading: isLoading,
            rule: rule,
            onSubmit: sent.add,
          ),
        ),
      ),
    );
  }

  void setField(WidgetTester tester, String name, DateTime? value) {
    tester
        .state<FormBuilderState>(find.byType(FormBuilder))
        .fields[name]!
        .didChange(value);
  }

  Future<void> setTimes(
    WidgetTester tester,
    DateTime start,
    DateTime end,
  ) async {
    setField(tester, 'startTime', start);
    setField(tester, 'endTime', end);
    await tester.pump();
  }

  Future<void> enterReason(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField).last, text);
    await tester.pump();
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.ensureVisible(find.text('overtime.create.submit'));
    await tester.tap(find.text('overtime.create.submit'));
    await tester.pumpAndSettle();
  }

  group('CreateOvertimeForm', () {
    testWidgets('given [empty form], when [submit], then shows validation', (
      tester,
    ) async {
      await pump(tester);

      await submit(tester);

      expect(sent, isEmpty);
      expect(find.text('validation.required'), findsWidgets);
    });

    testWidgets(
      'given [times and a short reason], when [submit], then asks for 3 characters',
      (tester) async {
        await pump(tester);
        await setTimes(
          tester,
          DateTime(2026, 11, 30, 18),
          DateTime(2026, 11, 30, 20),
        );
        await enterReason(tester, 'ab');

        await submit(tester);

        expect(sent, isEmpty);
        expect(find.text('validation.reason_length'), findsOneWidget);
      },
    );

    testWidgets(
      'given [valid request], when [submit], then sends a request for today',
      (tester) async {
        await pump(tester);
        expect(
          find.text('overtime.create.source_request_help'),
          findsOneWidget,
        );
        await setTimes(
          tester,
          DateTime(2026, 11, 30, 18),
          DateTime(2026, 11, 30, 20, 30),
        );
        await enterReason(tester, '  Month end close  ');

        await submit(tester);

        final req = sent.single;
        expect(req.source, 'request');
        expect(req.workDate, '2026-11-30');
        expect(req.startTime, '18:00');
        expect(req.endTime, '20:30');
        expect(req.reason, 'Month end close');
        expect(find.text('overtime.create.next_day_hint'), findsNothing);
      },
    );

    testWidgets(
      'given [end equals start], when [submit], then blocks with a message',
      (tester) async {
        await pump(tester);
        await setTimes(
          tester,
          DateTime(2026, 11, 30, 18),
          DateTime(2026, 11, 30, 18),
        );
        await enterReason(tester, 'Month end close');

        await submit(tester);

        expect(sent, isEmpty);
        expect(find.text('overtime.create.end_equals_start'), findsOneWidget);
      },
    );

    testWidgets(
      'given [end before start], when [entered], then shows the next-day hint and sends it',
      (tester) async {
        await pump(tester);
        await setTimes(
          tester,
          DateTime(2026, 11, 30, 22),
          DateTime(2026, 11, 30, 1),
        );
        expect(find.text('overtime.create.next_day_hint'), findsOneWidget);
        await enterReason(tester, 'Release night');

        await submit(tester);

        expect(sent.single.startTime, '22:00');
        expect(sent.single.endTime, '01:00');
      },
    );

    testWidgets(
      'given [only a start time], when [shown], then has no next-day hint',
      (tester) async {
        await pump(tester);

        setField(tester, 'startTime', DateTime(2026, 11, 30, 22));
        await tester.pump();

        expect(find.text('overtime.create.next_day_hint'), findsNothing);
      },
    );

    testWidgets(
      'given [claim chosen], when [submit], then explains it and sends yesterday as a claim',
      (tester) async {
        await pump(tester);

        await tester.tap(find.text('overtime.create.source_claim'));
        await tester.pumpAndSettle();
        expect(find.text('overtime.create.source_claim_help'), findsOneWidget);
        expect(find.text('overtime.create.source_request_help'), findsNothing);
        await setTimes(
          tester,
          DateTime(2026, 11, 29, 17),
          DateTime(2026, 11, 29, 19),
        );
        await enterReason(tester, 'Stayed for the deploy');
        await submit(tester);

        expect(sent.single.source, 'claim');
        expect(sent.single.workDate, '2026-11-29');
      },
    );

    testWidgets(
      'given [claim chosen], when [switched back], then request help and today return',
      (tester) async {
        await pump(tester);
        await tester.tap(find.text('overtime.create.source_claim'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('overtime.create.source_request'));
        await tester.pumpAndSettle();
        await setTimes(
          tester,
          DateTime(2026, 11, 30, 18),
          DateTime(2026, 11, 30, 20),
        );
        await enterReason(tester, 'Month end close');
        await submit(tester);

        expect(
          find.text('overtime.create.source_request_help'),
          findsOneWidget,
        );
        expect(sent.single.source, 'request');
        expect(sent.single.workDate, '2026-11-30');
      },
    );

    testWidgets('given [rules], when [shown], then renders the rules hint', (
      tester,
    ) async {
      await pump(tester, rule: OvertimeRuleRes.fake());

      expect(find.text('overtime.rules.title'), findsOneWidget);
      expect(find.text('overtime.rules.hint'), findsOneWidget);
    });

    testWidgets('given [no rules], when [shown], then has no rules hint', (
      tester,
    ) async {
      await pump(tester);

      expect(find.text('overtime.rules.title'), findsNothing);
    });

    testWidgets('given [loading], when [shown], then the button is busy', (
      tester,
    ) async {
      await pump(tester, isLoading: true);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets(
      'given [tapped date field], when [shown], then opens a date picker',
      (tester) async {
        await pump(tester);

        await tester.tap(find.byType(TextField).first);
        await tester.pumpAndSettle();

        expect(find.byType(DatePickerDialog), findsOneWidget);
      },
    );

    testWidgets(
      'given [tapped time field], when [shown], then opens a time picker',
      (tester) async {
        await pump(tester);

        await tester.tap(find.byType(TextField).at(1));
        await tester.pumpAndSettle();

        expect(find.byType(TimePickerDialog), findsOneWidget);
      },
    );
  });
}
