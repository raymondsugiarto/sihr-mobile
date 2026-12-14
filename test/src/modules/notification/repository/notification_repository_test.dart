import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_read_all_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_count_res.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:hr_mobile/src/modules/notification/repository/notification_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late NotificationRepository repository;

  setUp(() {
    dio = MockDio();
    repository = NotificationRepository(dio);
  });

  group('NotificationRepository', () {
    group('findByFilter', () {
      final filter = NotificationFilterReq.fake();
      final page = PaginationResult.fake<NotificationRes>(
        fakeContentGenerator: NotificationRes.fake,
      );

      test(
        'given [NotificationFilterReq], when success [findByFilter], then returns notifications',
        () async {
          when(
            dio.get('/notifications', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async =>
                mockRawResponse(data: envelope(page.toJson((r) => r.toJson()))),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.items.first.id, page.items.first.id);
        },
      );

      test(
        'given [NotificationFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
        () async {
          when(
            dio.get(any, queryParameters: anyNamed('queryParameters')),
          ).thenThrow(mockDioError());

          expect(
            () => repository.findByFilter(filter),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('findUnreadCount', () {
      test(
        'given [nothing], when success [findUnreadCount], then returns the count',
        () async {
          when(dio.get('/notifications/unread-count')).thenAnswer(
            (_) async => mockRawResponse(
              data: envelope(NotificationCountRes(count: 7).toJson()),
            ),
          );

          expect((await repository.findUnreadCount()).data.count, 7);
        },
      );

      test(
        'given [nothing], when failed [findUnreadCount], then throws ApiErrorResponse',
        () async {
          when(dio.get(any)).thenThrow(mockDioError(statusCode: 500));

          expect(
            () => repository.findUnreadCount(),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });

    group('read', () {
      test(
        'given [id], when success [read], then returns the notification',
        () async {
          final notification = NotificationRes.fake();
          when(dio.post('/notifications/n1/read')).thenAnswer(
            (_) async => mockRawResponse(data: envelope(notification.toJson())),
          );

          expect((await repository.read('n1')).data.id, notification.id);
        },
      );

      test(
        'given [id], when failed [read], then throws ApiErrorResponse',
        () async {
          when(dio.post(any)).thenThrow(mockDioError(statusCode: 404));

          expect(() => repository.read('n1'), throwsA(isA<ApiErrorResponse>()));
        },
      );
    });

    group('readAll', () {
      test(
        'given [nothing], when success [readAll], then returns the updated count',
        () async {
          when(dio.post('/notifications/read-all')).thenAnswer(
            (_) async => mockRawResponse(
              data: envelope(NotificationReadAllRes(updated: 4).toJson()),
            ),
          );

          expect((await repository.readAll()).data.updated, 4);
        },
      );

      test(
        'given [nothing], when failed [readAll], then throws ApiErrorResponse',
        () async {
          when(dio.post(any)).thenThrow(mockDioError(statusCode: 500));

          expect(() => repository.readAll(), throwsA(isA<ApiErrorResponse>()));
        },
      );
    });
  });
}
