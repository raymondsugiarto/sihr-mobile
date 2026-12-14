import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_count_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_read_all_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:hr_mobile/src/modules/notification/service/notification_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockNotificationRepository repository;
  late NotificationService service;
  final filter = NotificationFilterReq.fake();
  final notification = NotificationRes.fake();

  setUp(() {
    repository = MockNotificationRepository();
    service = NotificationService(repository);
  });

  void stubCount(int count) => when(repository.findUnreadCount()).thenAnswer(
    (_) async => ApiResponse.fake(
      fakeContentGenerator: () => NotificationCountRes(count: count),
    ),
  );

  group('NotificationService', () {
    group('findByFilter', () {
      test(
        'given [filter], when success [findByFilter], then unwraps data',
        () async {
          final page = PaginationResult.fake<NotificationRes>(
            fakeContentGenerator: NotificationRes.fake,
          );
          when(repository.findByFilter(filter)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => page),
          );

          expect(await service.findByFilter(filter), page);
        },
      );

      test(
        'given [filter], when failed [findByFilter], then throws AppError',
        () async {
          when(repository.findByFilter(filter)).thenThrow(Exception('500'));

          expect(() => service.findByFilter(filter), throwsA(isA<AppError>()));
        },
      );
    });

    group('findUnreadCount', () {
      test(
        'given [nothing], when success [findUnreadCount], then returns and shares the count',
        () async {
          stubCount(5);

          expect(await service.findUnreadCount(), 5);
          expect(service.unreadCount.value, 5);
        },
      );

      test(
        'given [nothing], when failed [findUnreadCount], then throws AppError',
        () async {
          when(repository.findUnreadCount()).thenThrow(Exception('500'));

          expect(() => service.findUnreadCount(), throwsA(isA<AppError>()));
        },
      );
    });

    group('read', () {
      test(
        'given [id], when success [read], then returns it and refreshes the badge',
        () async {
          when(repository.read('n1')).thenAnswer(
            (_) async =>
                ApiResponse.fake(fakeContentGenerator: () => notification),
          );
          stubCount(2);

          expect(await service.read('n1'), notification);
          expect(service.unreadCount.value, 2);
        },
      );

      test(
        'given [id], when the badge refresh fails, then still returns the notification',
        () async {
          when(repository.read('n1')).thenAnswer(
            (_) async =>
                ApiResponse.fake(fakeContentGenerator: () => notification),
          );
          when(repository.findUnreadCount()).thenThrow(Exception('offline'));

          expect(await service.read('n1'), notification);
          expect(service.unreadCount.value, 0);
        },
      );

      test('given [id], when failed [read], then throws AppError', () async {
        when(repository.read('n1')).thenThrow(Exception('404'));

        expect(() => service.read('n1'), throwsA(isA<AppError>()));
      });
    });

    group('readAll', () {
      test(
        'given [unread], when success [readAll], then returns updated and clears the badge',
        () async {
          stubCount(5);
          await service.findUnreadCount();
          when(repository.readAll()).thenAnswer(
            (_) async => ApiResponse.fake(
              fakeContentGenerator: () => NotificationReadAllRes(updated: 5),
            ),
          );

          expect(await service.readAll(), 5);
          expect(service.unreadCount.value, 0);
        },
      );

      test(
        'given [unread], when failed [readAll], then throws AppError',
        () async {
          when(repository.readAll()).thenThrow(Exception('500'));

          expect(() => service.readAll(), throwsA(isA<AppError>()));
        },
      );
    });
  });
}
