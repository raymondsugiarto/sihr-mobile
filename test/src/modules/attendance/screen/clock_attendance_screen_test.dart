import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/entity/pagination_meta.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_bloc.dart';
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_event.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_day_status.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:hr_mobile/src/modules/attendance/screen/clock_attendance_screen.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:mocktail/mocktail.dart';

class MockAttendanceBloc
    extends MockBloc<AttendanceEvent, BlocState<dynamic, AttendanceEvent>>
    implements AttendanceBloc {}

class MockNotificationBloc
    extends MockBloc<NotificationEvent, BlocState<dynamic, NotificationEvent>>
    implements NotificationBloc {}

typedef _State = BlocState<dynamic, AttendanceEvent>;

void main() {
  late MockAttendanceBloc bloc;
  late StreamController<_State> states;
  final today = DateTime(2026, 11, 30);
  final filter = AttendanceDayFilterReq(
    startDate: '2026-11-30',
    endDate: '2026-11-30',
  );

  PaginationResult<AttendanceDayRes> page(AttendanceDayRes? day) =>
      PaginationResult(
        items: day == null ? [] : [day],
        pagination: PaginationMeta(
          page: 1,
          pageSize: 1,
          totalItems: 1,
          totalPages: 1,
        ),
      );

  /// A findByFilter for exactly today (filters have no value equality).
  final findsToday = isA<AttendanceEvent>().having(
    (e) => e.mapOrNull(
      findByFilter: (f) => '${f.params.startDate}/${f.params.endDate}',
    ),
    'range',
    '2026-11-30/2026-11-30',
  );

  setUpAll(() {
    registerFallbackValue(const AttendanceEvent.clockIn());
    registerFallbackValue(const NotificationEvent.findUnreadCount());
  });

  setUp(() {
    bloc = MockAttendanceBloc();
    states = StreamController<_State>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    getIt.registerSingleton<AttendanceBloc>(bloc);
    final bell = MockNotificationBloc();
    whenListen(
      bell,
      const Stream<BlocState<dynamic, NotificationEvent>>.empty(),
      initialState: const BlocState<dynamic, NotificationEvent>.initial(),
    );
    when(() => bell.unreadCount).thenReturn(ValueNotifier<int>(0));
    getIt.registerSingleton<NotificationBloc>(bell);
  });

  tearDown(() async {
    await states.close();
    await getIt.reset();
  });

  Future<void> pump(WidgetTester tester, {DateTime? now, ThemeData? theme}) =>
      tester.pumpWidget(
        MaterialApp(
          theme: theme ?? AppTheme.light(),
          home: ClockAttendanceScreen(today: now ?? today),
        ),
      );

  Future<void> emit(WidgetTester tester, _State state) async {
    states.add(state);
    await tester.pump();
  }

  group('ClockAttendanceScreen', () {
    testWidgets(
      'given [no clock-in], when [loaded], then offers clock in and sends clockIn',
      (tester) async {
        await pump(tester);
        verify(() => bloc.add(any(that: findsToday))).called(1);
        await emit(
          tester,
          BlocState<
            PaginationResult<AttendanceDayRes>,
            AttendanceEvent
          >.success(
            data: page(AttendanceDayRes.fake()..clockIn = null),
            event: AttendanceEvent.findByFilter(params: filter),
          ),
        );

        await tester.tap(find.text('attendance.clock.clock_in'));

        verify(() => bloc.add(const AttendanceEvent.clockIn())).called(1);
      },
    );

    testWidgets('given [clocked in], when [loaded], then offers clock out', (
      tester,
    ) async {
      await pump(tester);
      await emit(
        tester,
        BlocState<PaginationResult<AttendanceDayRes>, AttendanceEvent>.success(
          data: page(AttendanceDayRes.fake()),
          event: AttendanceEvent.findByFilter(params: filter),
        ),
      );

      await tester.tap(find.text('attendance.clock.clock_out'));

      verify(() => bloc.add(const AttendanceEvent.clockOut())).called(1);
    });

    testWidgets(
      'given [clocked in and out], when [loaded], then shows done and disables',
      (tester) async {
        await pump(tester);
        await emit(
          tester,
          BlocState<
            PaginationResult<AttendanceDayRes>,
            AttendanceEvent
          >.success(
            data: page(
              AttendanceDayRes.fake()
                ..clockOut = AttendanceEventRes.fake()
                ..workedMinutes = 480,
            ),
            event: AttendanceEvent.findByFilter(params: filter),
          ),
        );

        expect(find.text('attendance.search.worked'), findsOneWidget);
        await tester.tap(find.text('attendance.clock.done'));

        verifyNever(
          () => bloc.add(
            any(
              that: isA<AttendanceEvent>().having(
                (e) => e.mapOrNull(clockOut: (_) => 1),
                'clockOut',
                1,
              ),
            ),
          ),
        );
      },
    );

    testWidgets(
      'given [morning, afternoon, evening], when [opened], then shows corresponding greeting',
      (tester) async {
        await pump(tester, now: DateTime(2026, 11, 30, 8, 15));
        expect(find.text('attendance.clock.greeting_morning'), findsOneWidget);

        await pump(tester, now: DateTime(2026, 11, 30, 14, 30));
        expect(
          find.text('attendance.clock.greeting_afternoon'),
          findsOneWidget,
        );

        await pump(tester, now: DateTime(2026, 11, 30, 19, 45));
        expect(find.text('attendance.clock.greeting_evening'), findsOneWidget);
      },
    );

    testWidgets(
      'given [day off], when [loaded], then displays day off shift icon',
      (tester) async {
        await pump(tester);
        await emit(
          tester,
          BlocState<
            PaginationResult<AttendanceDayRes>,
            AttendanceEvent
          >.success(
            data: page(
              AttendanceDayRes.fake()
                ..status = AttendanceDayStatus.dayOff.value,
            ),
            event: AttendanceEvent.findByFilter(params: filter),
          ),
        );

        expect(find.byIcon(Icons.weekend_outlined), findsOneWidget);
        expect(find.text('attendance.clock.day_off'), findsOneWidget);
      },
    );

    testWidgets(
      'given [holiday], when [loaded], then displays holiday shift icon',
      (tester) async {
        await pump(tester);
        await emit(
          tester,
          BlocState<
            PaginationResult<AttendanceDayRes>,
            AttendanceEvent
          >.success(
            data: page(
              AttendanceDayRes.fake()
                ..status = AttendanceDayStatus.holiday.value
                ..holidayName = 'National Day',
            ),
            event: AttendanceEvent.findByFilter(params: filter),
          ),
        );

        expect(find.byIcon(Icons.celebration_outlined), findsOneWidget);
        expect(find.text('National Day'), findsOneWidget);
      },
    );

    testWidgets(
      'given [day without shift], when [loaded], then shows no shift message',
      (tester) async {
        await pump(tester);
        await emit(
          tester,
          BlocState<
            PaginationResult<AttendanceDayRes>,
            AttendanceEvent
          >.success(
            data: page(AttendanceDayRes.fake()..shiftName = null),
            event: AttendanceEvent.findByFilter(params: filter),
          ),
        );

        expect(find.text('attendance.clock.no_shift'), findsOneWidget);
      },
    );

    testWidgets(
      'given [pull to refresh], when [dragged down], then refreshes today attendance',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: const ClockAttendanceScreen(),
          ),
        );

        await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
        await tester.pumpAndSettle();

        verify(
          () => bloc.add(
            any(
              that: isA<AttendanceEvent>().having(
                (e) => e.mapOrNull(findByFilter: (_) => true),
                'findByFilter',
                true,
              ),
            ),
          ),
        ).called(2);
      },
    );

    testWidgets(
      'given [quick actions], when [tapped], then navigates to correction and roster routes',
      (tester) async {
        final router = GoRouter(
          initialLocation: AppRoute.clockAttendance.path,
          routes: [
            GoRoute(
              path: AppRoute.clockAttendance.path,
              builder: (_, _) => const ClockAttendanceScreen(),
            ),
            GoRoute(
              path: AppRoute.createAttendanceCorrection.path,
              builder: (_, _) => const Scaffold(body: Text('correction-page')),
            ),
            GoRoute(
              path: AppRoute.searchRoster.path,
              builder: (_, _) => const Scaffold(body: Text('roster-page')),
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
        );

        await tester.scrollUntilVisible(
          find.text('attendance.clock.quick_correction'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('attendance.clock.quick_correction'));
        await tester.pumpAndSettle();
        expect(find.text('correction-page'), findsOneWidget);

        router.pop();
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('attendance.clock.quick_roster'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('attendance.clock.quick_roster'));
        await tester.pumpAndSettle();
        expect(find.text('roster-page'), findsOneWidget);
      },
    );

    testWidgets(
      'given [reason required], when [clock in], then asks and retries with the reason',
      (tester) async {
        await pump(tester);
        await emit(
          tester,
          BlocState<
            PaginationResult<AttendanceDayRes>,
            AttendanceEvent
          >.success(
            data: page(null),
            event: AttendanceEvent.findByFilter(params: filter),
          ),
        );
        await tester.tap(find.text('attendance.clock.clock_in'));
        await emit(tester, const _State.loading());
        await emit(
          tester,
          const _State.error(AppError(AppErrorType.reasonRequired)),
        );
        await tester.pumpAndSettle();

        expect(find.text('attendance.clock.reason_title'), findsOneWidget);
        await tester.enterText(find.byType(TextField), 'Supplier visit');
        await tester.tap(find.text('attendance.clock.reason_submit'));
        await tester.pumpAndSettle();

        verify(
          () =>
              bloc.add(const AttendanceEvent.clockIn(reason: 'Supplier visit')),
        ).called(1);
      },
    );

    testWidgets(
      'given [clock success], when [listener], then confirms and reloads today',
      (tester) async {
        await pump(tester);
        await emit(
          tester,
          BlocState<AttendanceEventRes, AttendanceEvent>.success(
            data: AttendanceEventRes.fake()..status = 'pending',
            event: const AttendanceEvent.clockIn(),
          ),
        );

        expect(find.text('attendance.clock.success_pending'), findsOneWidget);
        verify(() => bloc.add(any(that: findsToday))).called(2);
      },
    );

    testWidgets(
      'given [clockOut success], when [listener], then confirms clock out and reloads',
      (tester) async {
        await pump(tester);
        await emit(
          tester,
          BlocState<AttendanceEventRes, AttendanceEvent>.success(
            data: AttendanceEventRes.fake(),
            event: const AttendanceEvent.clockOut(),
          ),
        );

        expect(find.text('attendance.clock.success_out'), findsOneWidget);
        verify(() => bloc.add(any(that: findsToday))).called(2);
      },
    );

    testWidgets(
      'given [other error], when [listener], then shows the message',
      (tester) async {
        await pump(tester);
        await emit(tester, const _State.error(AppError('location blocked')));

        expect(find.text('location blocked'), findsOneWidget);
      },
    );

    Future<void> pumpConsent(
      WidgetTester tester, {
      required bool accept,
    }) async {
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => ClockAttendanceScreen(today: today),
          ),
          GoRoute(
            path: AppRoute.createConsent.path,
            builder: (ctx, _) => Scaffold(
              body: TextButton(
                onPressed: () => ctx.pop(accept),
                child: const Text('consent-page'),
              ),
            ),
          ),
        ],
      );
      await tester.pumpWidget(
        MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
      );
      await emit(
        tester,
        BlocState<PaginationResult<AttendanceDayRes>, AttendanceEvent>.success(
          data: page(null),
          event: AttendanceEvent.findByFilter(params: filter),
        ),
      );
      await tester.tap(find.text('attendance.clock.clock_in'));
      await emit(tester, const _State.loading());
      await emit(
        tester,
        const _State.error(AppError(AppErrorType.locationConsentRequired)),
      );
      await tester.pumpAndSettle();
      expect(find.text('consent-page'), findsOneWidget);
      await tester.tap(find.text('consent-page'));
      await tester.pumpAndSettle();
    }

    testWidgets(
      'given [consent required], when [accepted], then retries the clock in',
      (tester) async {
        await pumpConsent(tester, accept: true);

        verify(() => bloc.add(const AttendanceEvent.clockIn())).called(2);
      },
    );

    testWidgets(
      'given [consent required], when [declined], then stays blocked with a message',
      (tester) async {
        await pumpConsent(tester, accept: false);

        verify(() => bloc.add(const AttendanceEvent.clockIn())).called(1);
        expect(find.text('errors.location_consent_required'), findsOneWidget);
      },
    );
  });
}
