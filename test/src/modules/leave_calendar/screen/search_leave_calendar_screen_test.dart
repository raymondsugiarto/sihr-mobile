import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_bloc.dart';
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_event.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_day_item.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_entry_item.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_calendar/model/leave_calendar_res.dart';
import 'package:hr_mobile/src/modules/leave_calendar/screen/search_leave_calendar_screen.dart';
import 'package:mocktail/mocktail.dart';

class MockLeaveCalendarBloc
    extends MockBloc<LeaveCalendarEvent, BlocState<dynamic, LeaveCalendarEvent>>
    implements LeaveCalendarBloc {}

typedef _State = BlocState<dynamic, LeaveCalendarEvent>;

void main() {
  late MockLeaveCalendarBloc bloc;
  late StreamController<_State> states;

  setUpAll(
    () => registerFallbackValue(
      LeaveCalendarEvent.findByFilter(params: LeaveCalendarFilterReq.fake()),
    ),
  );

  setUp(() {
    bloc = MockLeaveCalendarBloc();
    states = StreamController<_State>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    getIt.registerSingleton<LeaveCalendarBloc>(bloc);
  });

  tearDown(() async {
    await states.close();
    await getIt.reset();
  });

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: SearchLeaveCalendarScreen(today: DateTime(2026, 11, 15)),
    ),
  );

  Future<void> emit(WidgetTester tester, _State state) async {
    states.add(state);
    await tester.pump();
  }

  _State success(LeaveCalendarRes data) =>
      BlocState<LeaveCalendarRes, LeaveCalendarEvent>.success(
        data: data,
        event: LeaveCalendarEvent.findByFilter(
          params: LeaveCalendarFilterReq.fake(),
        ),
      );

  Matcher range(String start, String end) => isA<LeaveCalendarEvent>().having(
    (e) => e.mapOrNull(
      findByFilter: (f) => '${f.params.startDate}/${f.params.endDate}',
    ),
    'range',
    '$start/$end',
  );

  group('SearchLeaveCalendarScreen', () {
    testWidgets('given [opened], when [first load], then requests the month', (
      tester,
    ) async {
      await pump(tester);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      verify(
        () => bloc.add(any(that: range('2026-11-01', '2026-11-30'))),
      ).called(1);
    });

    testWidgets('given [leave days], when [loaded], then groups by date', (
      tester,
    ) async {
      await pump(tester);
      await emit(
        tester,
        success(
          LeaveCalendarRes.fake()
            ..days = [
              LeaveCalendarDayItem.fake(),
              LeaveCalendarDayItem(
                date: '2026-11-12',
                entries: [
                  LeaveCalendarEntryItem.fake()
                    ..status = 'pending'
                    ..units = 0.5,
                ],
              ),
            ],
        ),
      );

      expect(find.textContaining('Annual leave'), findsNWidgets(2));
      expect(find.text('approval.approved'), findsOneWidget);
      expect(find.text('approval.pending'), findsOneWidget);
    });

    testWidgets('given [no leave], when [loaded], then shows the empty state', (
      tester,
    ) async {
      await pump(tester);
      await emit(tester, success(LeaveCalendarRes.fake()..days = []));

      expect(find.text('leave.calendar.empty'), findsOneWidget);
    });

    testWidgets('given [unexpected payload], when [loaded], then shows empty', (
      tester,
    ) async {
      await pump(tester);
      await emit(
        tester,
        BlocState<void, LeaveCalendarEvent>.success(
          event: LeaveCalendarEvent.findByFilter(
            params: LeaveCalendarFilterReq.fake(),
          ),
        ),
      );

      expect(find.text('leave.calendar.empty'), findsOneWidget);
    });

    testWidgets(
      'given [month switch], when [tapped], then reloads that month',
      (tester) async {
        await pump(tester);
        await emit(tester, success(LeaveCalendarRes.fake()));

        await tester.tap(find.byIcon(Icons.chevron_right));
        await tester.pump();
        await tester.tap(find.byIcon(Icons.chevron_left));
        await tester.tap(find.byIcon(Icons.chevron_left));
        await tester.pump();

        verify(
          () => bloc.add(any(that: range('2026-12-01', '2026-12-31'))),
        ).called(1);
        verify(
          () => bloc.add(any(that: range('2026-10-01', '2026-10-31'))),
        ).called(1);
      },
    );

    testWidgets('given [pull to refresh], when [dragged], then reloads', (
      tester,
    ) async {
      await pump(tester);
      await emit(tester, success(LeaveCalendarRes.fake()));

      await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
      await tester.pumpAndSettle();

      verify(
        () => bloc.add(any(that: range('2026-11-01', '2026-11-30'))),
      ).called(2);
    });

    testWidgets('given [error], when [shown], then retries the month', (
      tester,
    ) async {
      await pump(tester);
      await emit(tester, const _State.error(AppError('offline')));

      expect(find.text('offline'), findsOneWidget);
      await tester.tap(find.text('common.retry'));
      await tester.pump();

      verify(
        () => bloc.add(any(that: range('2026-11-01', '2026-11-30'))),
      ).called(2);
    });
  });
}
