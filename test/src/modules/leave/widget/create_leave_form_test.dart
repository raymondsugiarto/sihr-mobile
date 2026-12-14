import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/widget/create_leave_form.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';

void main() {
  final today = DateTime(2026, 11, 30);
  late List<LeaveRequestCreateReq> sent;
  late int picks;
  final annual = LeaveTypeRes.fake()..name = 'Annual leave';
  final sick = LeaveTypeRes.fake()
    ..name = 'Sick leave'
    ..allowHalfDay = false
    ..requiresAttachment = true;

  setUp(() {
    sent = [];
    picks = 0;
  });

  Future<void> pump(
    WidgetTester tester, {
    bool isLoading = false,
    Future<LeaveAttachmentDto?> Function()? pick,
  }) async {
    await tester.binding.setSurfaceSize(const Size(420, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: CreateLeaveForm(
            types: [annual, sick],
            today: today,
            isLoading: isLoading,
            onSubmit: sent.add,
            onPickAttachment:
                pick ??
                () async {
                  picks++;
                  return LeaveAttachmentDto(
                    name: 'note.pdf',
                    bytes: Uint8List.fromList([1]),
                  );
                },
          ),
        ),
      ),
    );
  }

  Future<void> choose(WidgetTester tester, String name) async {
    await tester.tap(find.byType(DropdownButton<LeaveTypeRes>));
    await tester.pumpAndSettle();
    await tester.tap(find.text(name).last);
    await tester.pumpAndSettle();
  }

  void setDate(WidgetTester tester, String name, DateTime? value) {
    tester
        .state<FormBuilderState>(find.byType(FormBuilder))
        .fields[name]!
        .didChange(value);
  }

  Future<void> enterReason(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField).last, text);
    await tester.pump();
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.ensureVisible(find.text('leave.create.submit'));
    await tester.tap(find.text('leave.create.submit'));
    await tester.pumpAndSettle();
  }

  group('CreateLeaveForm', () {
    testWidgets('given [empty form], when [submit], then shows validation', (
      tester,
    ) async {
      await pump(tester);

      await submit(tester);

      expect(sent, isEmpty);
      expect(find.text('validation.required'), findsWidgets);
    });

    testWidgets(
      'given [a type and a short reason], when [submit], then asks for 3 characters',
      (tester) async {
        await pump(tester);
        await choose(tester, 'Annual leave');
        await enterReason(tester, 'ab');

        await submit(tester);

        expect(sent, isEmpty);
        expect(find.text('validation.reason_length'), findsOneWidget);
      },
    );

    testWidgets(
      'given [half-day type, one day], when [submit], then sends a one-day request',
      (tester) async {
        await pump(tester);
        await choose(tester, 'Annual leave');
        expect(find.text('leave.create.start_half_day'), findsOneWidget);
        expect(find.text('leave.create.end_half_day'), findsNothing);
        await tester.tap(find.text('leave.create.start_half_day'));
        await enterReason(tester, '  Family event  ');

        await submit(tester);

        final req = sent.single;
        expect(req.leaveTypeId, annual.id);
        expect(req.startDate, '2026-11-30');
        expect(req.endDate, '2026-11-30');
        expect(req.startHalfDay, isTrue);
        expect(req.endHalfDay, isFalse);
        expect(req.reason, 'Family event');
        expect(req.attachment, isNull);
      },
    );

    testWidgets(
      'given [type without half days], when [selected], then hides half-day switches and attachment',
      (tester) async {
        await pump(tester);
        await choose(tester, 'Annual leave');
        expect(find.text('leave.create.attachment'), findsNothing);

        await choose(tester, 'Sick leave');

        expect(find.text('leave.create.start_half_day'), findsNothing);
        expect(find.text('leave.create.attachment'), findsOneWidget);
      },
    );

    testWidgets(
      'given [attachment required], when [submit without file], then blocks and shows the hint',
      (tester) async {
        await pump(tester);
        await choose(tester, 'Sick leave');
        await enterReason(tester, 'Fever and flu');

        await submit(tester);

        expect(sent, isEmpty);
        expect(find.text('leave.create.attachment_required'), findsOneWidget);
      },
    );

    testWidgets(
      'given [attachment required], when [file picked and submit], then sends the file',
      (tester) async {
        await pump(tester);
        await choose(tester, 'Sick leave');
        await enterReason(tester, 'Fever and flu');
        await tester.tap(find.text('leave.create.attachment'));
        await tester.pumpAndSettle();
        expect(find.text('note.pdf'), findsOneWidget);

        await submit(tester);

        expect(picks, 1);
        expect(sent.single.attachment?.name, 'note.pdf');
        expect(sent.single.startHalfDay, isFalse);
        expect(find.text('leave.create.attachment_required'), findsNothing);
      },
    );

    testWidgets('given [pick cancelled], when [attach], then keeps the hint', (
      tester,
    ) async {
      await pump(tester, pick: () async => null);
      await choose(tester, 'Sick leave');

      await tester.tap(find.text('leave.create.attachment'));
      await tester.pumpAndSettle();

      expect(find.text('leave.create.attachment'), findsOneWidget);
    });

    testWidgets(
      'given [two-day range], when [half-day type chosen], then offers and sends the end half-day',
      (tester) async {
        await pump(tester);
        await choose(tester, 'Annual leave');

        setDate(tester, 'endDate', DateTime(2026, 12, 2));
        await tester.pumpAndSettle();
        expect(find.text('leave.create.end_half_day'), findsOneWidget);
        await tester.tap(find.text('leave.create.end_half_day'));
        await enterReason(tester, 'Trip abroad');
        await submit(tester);

        final req = sent.single;
        expect(req.startDate, '2026-11-30');
        expect(req.endDate, '2026-12-02');
        expect(req.endHalfDay, isTrue);
        expect(req.startHalfDay, isFalse);
      },
    );

    testWidgets(
      'given [end before start], when [submit], then shows the error',
      (tester) async {
        await pump(tester);
        await choose(tester, 'Annual leave');
        await enterReason(tester, 'Trip abroad');

        setDate(tester, 'endDate', DateTime(2026, 11, 29));
        await submit(tester);

        expect(sent, isEmpty);
        expect(find.text('leave.create.end_before_start'), findsOneWidget);
      },
    );

    testWidgets(
      'given [start after end], when [start changes], then the end date follows',
      (tester) async {
        await pump(tester);
        await choose(tester, 'Annual leave');
        await enterReason(tester, 'Trip abroad');

        setDate(tester, 'startDate', DateTime(2026, 12, 5));
        await submit(tester);

        expect(sent.single.startDate, '2026-12-05');
        expect(sent.single.endDate, '2026-12-05');
      },
    );

    testWidgets('given [cleared dates], when [changed], then keeps the dates', (
      tester,
    ) async {
      await pump(tester);

      setDate(tester, 'startDate', null);
      setDate(tester, 'endDate', null);
      await tester.pumpAndSettle();
      await choose(tester, 'Annual leave');
      await enterReason(tester, 'Trip abroad');
      await submit(tester);

      expect(sent, isEmpty);
      expect(find.text('validation.required'), findsWidgets);
    });

    testWidgets('given [loading], when [rendered], then disables the button', (
      tester,
    ) async {
      await pump(tester, isLoading: true);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('leave.create.submit'), findsNothing);
    });
  });
}
