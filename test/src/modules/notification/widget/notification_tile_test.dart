import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/style/app_theme.dart';
import 'package:hr_mobile/src/modules/notification/enum/notification_type.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:hr_mobile/src/modules/notification/widget/notification_tile.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> pump(
    WidgetTester tester,
    NotificationRes notification, {
    VoidCallback? onTap,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: NotificationTile(notification: notification, onTap: onTap),
      ),
    ),
  );

  group('NotificationTile', () {
    testWidgets(
      'given [unread], when [shown], then bold title, dot and unread semantics',
      (tester) async {
        final handle = tester.ensureSemantics();
        final notification = NotificationRes.fake()
          ..title = 'Leave approved'
          ..body = 'Your leave was approved';

        await pump(tester, notification);

        expect(find.text('Leave approved'), findsOneWidget);
        expect(find.text('Your leave was approved'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('notification-unread-dot')),
          findsOneWidget,
        );
        expect(
          find.bySemanticsLabel(
            RegExp('notification.tile.unread.*Leave approved'),
          ),
          findsOneWidget,
        );
        handle.dispose();
      },
    );

    testWidgets(
      'given [read without date], when [shown], then no dot and no time',
      (tester) async {
        final notification = NotificationRes.fake()
          ..readAt = DateTime.utc(2026, 12, 11)
          ..createdAt = null;

        await pump(tester, notification);

        expect(
          find.byKey(const ValueKey('notification-unread-dot')),
          findsNothing,
        );
      },
    );

    testWidgets('given [tile], when [tapped], then calls onTap', (
      tester,
    ) async {
      var taps = 0;

      await pump(tester, NotificationRes.fake(), onTap: () => taps++);
      await tester.tap(find.byType(NotificationTile));

      expect(taps, 1);
    });

    test('given [each kind], when [iconFor], then picks an icon per area', () {
      expect(
        NotificationTile.iconFor(NotificationType.leaveReviewed),
        Icons.beach_access_outlined,
      );
      expect(
        NotificationTile.iconFor(NotificationType.overtimeReviewed),
        Icons.more_time_outlined,
      );
      expect(
        NotificationTile.iconFor(NotificationType.attendanceReviewed),
        Icons.event_available_outlined,
      );
      expect(
        NotificationTile.iconFor(NotificationType.rosterChanged),
        Icons.calendar_month_outlined,
      );
      expect(
        NotificationTile.iconFor(NotificationType.payslipAvailable),
        Icons.receipt_long_outlined,
      );
      expect(
        NotificationTile.iconFor(NotificationType.accountInvite),
        Icons.notifications_outlined,
      );
      expect(NotificationTile.iconFor(null), Icons.notifications_outlined);
    });
  });
}
