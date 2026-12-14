import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/notification/enum/notification_type.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_count_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_data_item.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_read_all_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';

void main() {
  group('NotificationRes', () {
    test(
      'given [JSON with readAt], when [fromJson], then maps and is read',
      () {
        final json = NotificationRes.fake().toJson()
          ..['readAt'] = '2026-12-11T09:00:00Z';

        final result = NotificationRes.fromJson(json);

        expect(result.isRead, isTrue);
        expect(result.notificationType, NotificationType.leaveReviewed);
        expect(result.data?.employeeId, 'employee-1');
        expect(NotificationRes.fromJson(result.toJson()).id, result.id);
      },
    );

    test(
      'given [JSON without readAt or data], when [fromJson], then unread',
      () {
        final result = NotificationRes.fromJson({
          'id': 'n1',
          'type': 'account.invite',
          'title': 'Welcome',
          'body': 'Hello',
          'createdAt': '2026-12-10T08:00:00Z',
          'readAt': null,
        });

        expect(result.isRead, isFalse);
        expect(result.data, isNull);
        expect(result.notificationType, NotificationType.accountInvite);
      },
    );
  });

  group('NotificationFilterReq', () {
    test('given [unreadOnly], when [toJson], then sends the query', () {
      expect(NotificationFilterReq.fake().toJson(), {
        'unreadOnly': true,
        'page': 1,
        'pageSize': 20,
      });
    });

    test('given [no unreadOnly], when [toJson], then omits it', () {
      final json = NotificationFilterReq(page: 2).toJson();

      expect(json.containsKey('unreadOnly'), isFalse);
      expect(NotificationFilterReq.fromJson(json).page, 2);
    });
  });

  group('NotificationDataItem', () {
    test(
      'given [partial JSON], when [round trip], then keeps only set keys',
      () {
        final item = NotificationDataItem.fromJson({'id': 'e1'});

        expect(item.toJson(), {'id': 'e1'});
        expect(
          NotificationDataItem.fake().toJson()['employeeId'],
          'employee-1',
        );
      },
    );
  });

  group('NotificationCountRes and NotificationReadAllRes', () {
    test('given [JSON], when [round trip], then keeps the numbers', () {
      expect(
        NotificationCountRes.fromJson(
          NotificationCountRes.fake().toJson(),
        ).count,
        3,
      );
      expect(
        NotificationReadAllRes.fromJson(
          NotificationReadAllRes.fake().toJson(),
        ).updated,
        3,
      );
    });
  });
}
