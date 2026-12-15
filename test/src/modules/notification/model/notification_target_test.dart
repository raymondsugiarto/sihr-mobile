import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/notification/enum/notification_type.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_target.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('notificationTargetFor', () {
    const expected = {
      'leave.submitted': (AppRoute.searchLeave, false),
      'leave.reviewed': (AppRoute.searchLeave, false),
      'leave.cancelled': (AppRoute.searchLeave, false),
      'overtime.submitted': (AppRoute.searchOvertime, false),
      'overtime.reviewed': (AppRoute.searchOvertime, false),
      'overtime.cancelled': (AppRoute.searchOvertime, false),
      'attendance.pending_approval': (AppRoute.searchAttendance, true),
      'attendance.reviewed': (AppRoute.searchAttendance, true),
      'attendance.correction_submitted': (
        AppRoute.searchAttendanceCorrection,
        false,
      ),
      'attendance.correction_reviewed': (
        AppRoute.searchAttendanceCorrection,
        false,
      ),
      'roster.published': (AppRoute.searchRoster, true),
      'roster.changed': (AppRoute.searchRoster, true),
    };

    test(
      'given [each routable type], when [mapped], then returns its screen',
      () {
        expected.forEach((type, want) {
          final target = notificationTargetFor(type);
          expect(target?.route, want.$1, reason: type);
          expect(target?.isTab, want.$2, reason: type);
        });
      },
    );

    test(
      'given [payslip.available with an id], when [mapped], then opens the detail with the id',
      () {
        final target = notificationTargetFor('payslip.available', id: 'p1');

        expect(target?.route, AppRoute.detailPayslip);
        expect(target?.isTab, isFalse);
        expect(target?.extra, 'p1');
      },
    );

    test(
      'given [payslip.available without an id], when [mapped], then opens the list',
      () {
        expect(
          notificationTargetFor('payslip.available')?.route,
          AppRoute.searchPayslip,
        );
        expect(
          notificationTargetFor('payslip.available', id: '')?.route,
          AppRoute.searchPayslip,
        );
      },
    );

    test('given [account, unknown or null type], when [mapped], then null', () {
      expect(notificationTargetFor('account.invite'), isNull);
      expect(notificationTargetFor('account.password_reset'), isNull);
      expect(notificationTargetFor('something.else'), isNull);
      expect(notificationTargetFor(null), isNull);
    });

    test(
      'given [every NotificationType], when [mapped], then none is missed',
      () {
        final routable = NotificationType.values.where(
          (t) => notificationTargetFor(t.value) != null,
        );

        // The payslip type is covered by its own tests above.
        expect(routable, hasLength(expected.length + 1));
      },
    );
  });

  group('NotificationTarget.open', () {
    Future<GoRouter> pump(WidgetTester tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (_, _) => const Text('home')),
          for (final route in [AppRoute.searchLeave, AppRoute.searchRoster])
            GoRoute(path: route.path, builder: (_, _) => Text(route.name)),
          GoRoute(
            path: AppRoute.detailPayslip.path,
            builder: (_, state) => Text('payslip:${state.extra}'),
          ),
        ],
      );
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      return router;
    }

    testWidgets('given [pushed target], when [open], then stacks the screen', (
      tester,
    ) async {
      final router = await pump(tester);

      const NotificationTarget(AppRoute.searchLeave).open(router);
      await tester.pumpAndSettle();

      expect(find.text('searchLeave'), findsOneWidget);
      expect(router.canPop(), isTrue);
    });

    testWidgets('given [tab target], when [open], then replaces the stack', (
      tester,
    ) async {
      final router = await pump(tester);

      const NotificationTarget(AppRoute.searchRoster, isTab: true).open(router);
      await tester.pumpAndSettle();

      expect(find.text('searchRoster'), findsOneWidget);
      expect(router.canPop(), isFalse);
    });

    testWidgets('given [target with extra], when [open], then passes it', (
      tester,
    ) async {
      final router = await pump(tester);

      const NotificationTarget(
        AppRoute.detailPayslip,
        extra: 'p1',
      ).open(router);
      await tester.pumpAndSettle();

      expect(find.text('payslip:p1'), findsOneWidget);
    });
  });
}
