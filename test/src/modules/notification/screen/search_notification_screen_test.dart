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
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/modules/notification/enum/notification_type.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_data_item.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:hr_mobile/src/modules/notification/screen/search_notification_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockNotificationBloc
    extends MockBloc<NotificationEvent, BlocState<dynamic, NotificationEvent>>
    implements NotificationBloc {}

typedef _State = BlocState<dynamic, NotificationEvent>;

void main() {
  late MockNotificationBloc bloc;
  late StreamController<_State> states;

  NotificationRes item(String id, String type, {bool read = false}) =>
      NotificationRes.fake()
        ..id = id
        ..type = type
        ..title = 'title-$id'
        ..readAt = read ? DateTime.utc(2026, 12, 11) : null;

  PaginationResult<NotificationRes> page(
    List<NotificationRes> items, {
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

  /// The list request for [pageNumber] with the given filter.
  Matcher listRequest(int pageNumber, {bool unread = false}) =>
      isA<NotificationEvent>().having(
        (e) => e.mapOrNull(
          findByFilter: (f) =>
              '${f.params.page}/${f.params.unreadOnly ?? false}',
        ),
        'request',
        '$pageNumber/$unread',
      );

  setUpAll(
    () => registerFallbackValue(const NotificationEvent.findUnreadCount()),
  );

  setUp(() {
    bloc = MockNotificationBloc();
    states = StreamController<_State>();
    whenListen(bloc, states.stream, initialState: const _State.initial());
    getIt.registerSingleton<NotificationBloc>(bloc);
  });

  tearDown(() async {
    await states.close();
    await getIt.reset();
  });

  Future<GoRouter> pump(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const SearchNotificationScreen()),
        for (final route in [
          AppRoute.searchLeave,
          AppRoute.searchOvertime,
          AppRoute.searchRoster,
          AppRoute.searchAttendance,
          AppRoute.searchAttendanceCorrection,
        ])
          GoRoute(path: route.path, builder: (_, _) => Text(route.name)),
        GoRoute(
          path: AppRoute.detailPayslip.path,
          builder: (_, state) => Text('payslip:${state.extra}'),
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
    PaginationResult<NotificationRes> data, {
    bool unread = false,
    int pageNumber = 1,
  }) => emit(
    tester,
    BlocState<PaginationResult<NotificationRes>, NotificationEvent>.success(
      data: data,
      event: NotificationEvent.findByFilter(
        params: NotificationFilterReq(
          page: pageNumber,
          unreadOnly: unread ? true : null,
        ),
      ),
    ),
  );

  group('SearchNotificationScreen', () {
    testWidgets(
      'given [screen], when [opened], then shows loading and requests page 1',
      (tester) async {
        await pump(tester);

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        verify(() => bloc.add(any(that: listRequest(1)))).called(1);
      },
    );

    testWidgets(
      'given [notifications], when [loaded], then lists them with titles',
      (tester) async {
        await pump(tester);

        await loaded(
          tester,
          page([
            item('a', 'leave.reviewed'),
            item('b', 'roster.changed', read: true),
          ]),
        );

        expect(find.text('title-a'), findsOneWidget);
        expect(find.text('title-b'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('notification-unread-dot')),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'given [no notifications], when [loaded], then shows the empty state',
      (tester) async {
        await pump(tester);

        await loaded(tester, page([]));

        expect(find.text('notification.search.empty'), findsOneWidget);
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
      'given [Unread filter], when [selected], then reloads unread only',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a', 'leave.reviewed')]));

        await tester.tap(find.text('notification.search.filter_unread'));
        await tester.pump();

        verify(
          () => bloc.add(any(that: listRequest(1, unread: true))),
        ).called(1);

        await loaded(tester, page([]), unread: true);
        expect(find.text('notification.search.empty_unread'), findsOneWidget);

        await tester.tap(find.text('notification.search.filter_unread'));
        await tester.pump();
        verifyNever(() => bloc.add(any(that: listRequest(1, unread: true))));
      },
    );

    testWidgets(
      'given [late response for the old filter], when [listener], then ignores it',
      (tester) async {
        await pump(tester);
        await tester.tap(find.text('notification.search.filter_unread'));
        await tester.pump();

        await loaded(tester, page([item('stale', 'leave.reviewed')]));

        expect(find.text('title-stale'), findsNothing);
      },
    );

    testWidgets(
      'given [pull to refresh], when [dragged], then reloads page 1',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a', 'leave.reviewed')]));

        await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
        await tester.pumpAndSettle();

        verify(() => bloc.add(any(that: listRequest(1)))).called(2);
      },
    );

    testWidgets(
      'given [more pages], when [scrolled to the end], then loads the next page and appends',
      (tester) async {
        await pump(tester);
        final first = [
          for (var i = 0; i < 20; i++)
            item('n$i', 'leave.reviewed', read: true),
        ];
        await loaded(tester, page(first, totalPages: 2));

        await tester.drag(find.byType(ListView), const Offset(0, -6000));
        await tester.pump(const Duration(milliseconds: 100));
        verify(() => bloc.add(any(that: listRequest(2)))).called(1);
        expect(find.byType(CircularProgressIndicator), findsOneWidget);

        await loaded(
          tester,
          page(
            [item('last', 'leave.reviewed', read: true)],
            number: 2,
            totalPages: 2,
          ),
          pageNumber: 2,
        );
        await tester.drag(find.byType(ListView), const Offset(0, -6000));
        await tester.pump();

        expect(find.text('title-last'), findsOneWidget);
        verifyNever(() => bloc.add(any(that: listRequest(3))));
      },
    );

    testWidgets(
      'given [next page fails], when [error], then keeps the list and shows a message',
      (tester) async {
        await pump(tester);
        final first = [
          for (var i = 0; i < 20; i++)
            item('n$i', 'leave.reviewed', read: true),
        ];
        await loaded(tester, page(first, totalPages: 2));
        await tester.drag(find.byType(ListView), const Offset(0, -6000));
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
      await loaded(tester, page([item('a', 'leave.reviewed')], totalPages: 3));

      await loaded(
        tester,
        page([item('skipped', 'leave.reviewed')], number: 3, totalPages: 3),
        pageNumber: 3,
      );

      expect(find.text('title-skipped'), findsNothing);
    });

    testWidgets(
      'given [unread leave notification], when [tapped], then marks it read and opens Leave',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a', 'leave.reviewed')]));

        await tester.tap(find.text('title-a'));
        await tester.pumpAndSettle();

        verify(() => bloc.add(const NotificationEvent.read(id: 'a'))).called(1);
        expect(find.text('searchLeave'), findsOneWidget);
      },
    );

    testWidgets(
      'given [payslip.available notification], when [tapped], then opens the payslip with the data id',
      (tester) async {
        await pump(tester);
        await loaded(
          tester,
          page([
            item('a', 'payslip.available')
              ..data = NotificationDataItem(id: 'payslip-9'),
          ]),
        );

        await tester.tap(find.text('title-a'));
        await tester.pumpAndSettle();

        expect(find.text('payslip:payslip-9'), findsOneWidget);
      },
    );

    testWidgets(
      'given [read overtime notification], when [tapped], then opens Overtime without marking read',
      (tester) async {
        await pump(tester);
        await loaded(
          tester,
          page([item('a', 'overtime.reviewed', read: true)]),
        );

        await tester.tap(find.text('title-a'));
        await tester.pumpAndSettle();

        verifyNever(
          () => bloc.add(
            any(
              that: isA<NotificationEvent>().having(
                (e) => e.mapOrNull(read: (_) => true),
                'read',
                true,
              ),
            ),
          ),
        );
        expect(find.text('searchOvertime'), findsOneWidget);
      },
    );

    testWidgets(
      'given [roster and attendance notifications], when [tapped], then opens the tab and correction screens',
      (tester) async {
        final router = await pump(tester);
        await loaded(
          tester,
          page([
            item('r', NotificationType.rosterChanged.value, read: true),
            item(
              'c',
              NotificationType.attendanceCorrectionReviewed.value,
              read: true,
            ),
          ]),
        );

        await tester.tap(find.text('title-c'));
        await tester.pumpAndSettle();
        expect(find.text('searchAttendanceCorrection'), findsOneWidget);

        router.pop();
        await tester.pumpAndSettle();
        await tester.tap(find.text('title-r'));
        await tester.pumpAndSettle();
        expect(find.text('searchRoster'), findsOneWidget);
      },
    );

    testWidgets(
      'given [account notification], when [tapped], then stays and only marks read',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a', 'account.invite')]));

        await tester.tap(find.text('title-a'));
        await tester.pumpAndSettle();

        verify(() => bloc.add(const NotificationEvent.read(id: 'a'))).called(1);
        expect(find.text('title-a'), findsOneWidget);
      },
    );

    testWidgets(
      'given [read result], when [success], then the dot disappears',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a', 'account.invite')]));
        expect(
          find.byKey(const ValueKey('notification-unread-dot')),
          findsOneWidget,
        );

        await emit(
          tester,
          BlocState<NotificationRes, NotificationEvent>.success(
            data: item('a', 'account.invite', read: true),
            event: const NotificationEvent.read(id: 'a'),
          ),
        );

        expect(
          find.byKey(const ValueKey('notification-unread-dot')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'given [unread items], when [Mark all as read], then sends readAll and marks them read',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a', 'account.invite')]));

        await tester.tap(find.byTooltip('notification.search.mark_all'));
        verify(() => bloc.add(const NotificationEvent.readAll())).called(1);

        await emit(
          tester,
          const BlocState<int, NotificationEvent>.success(
            data: 1,
            event: NotificationEvent.readAll(),
          ),
        );

        expect(
          find.byKey(const ValueKey('notification-unread-dot')),
          findsNothing,
        );
        expect(find.text('notification.search.all_read'), findsOneWidget);
      },
    );

    testWidgets(
      'given [Unread filter], when [Mark all as read done], then the list empties',
      (tester) async {
        await pump(tester);
        await tester.tap(find.text('notification.search.filter_unread'));
        await tester.pump();
        await loaded(tester, page([item('a', 'account.invite')]), unread: true);

        await emit(
          tester,
          const BlocState<int, NotificationEvent>.success(
            data: 1,
            event: NotificationEvent.readAll(),
          ),
        );

        expect(find.text('notification.search.empty_unread'), findsOneWidget);
      },
    );

    testWidgets(
      'given [mark all fails], when [error], then shows the message and keeps the list',
      (tester) async {
        await pump(tester);
        await loaded(tester, page([item('a', 'account.invite')]));

        await emit(tester, const _State.error(AppError('cannot mark')));

        expect(find.text('cannot mark'), findsOneWidget);
        expect(find.text('title-a'), findsOneWidget);
      },
    );

    testWidgets('given [other success], when [listener], then ignores it', (
      tester,
    ) async {
      await pump(tester);
      await loaded(tester, page([item('a', 'account.invite')]));

      await emit(
        tester,
        const BlocState<int, NotificationEvent>.success(
          data: 2,
          event: NotificationEvent.findUnreadCount(),
        ),
      );
      await emit(
        tester,
        const BlocState<String, NotificationEvent>.success(
          data: 'x',
          event: NotificationEvent.read(id: 'a'),
        ),
      );

      expect(find.text('title-a'), findsOneWidget);
    });
  });
}
