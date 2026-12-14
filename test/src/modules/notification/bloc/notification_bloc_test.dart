import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_filter_req.dart';
import 'package:hr_mobile/src/modules/notification/model/notification_res.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

typedef _State = BlocState<dynamic, NotificationEvent>;

void main() {
  late MockNotificationService service;
  final filter = NotificationFilterReq.fake();
  final notification = NotificationRes.fake();
  final page = PaginationResult.fake<NotificationRes>(
    fakeContentGenerator: NotificationRes.fake,
  );
  const appError = AppError('some_exception');

  setUp(() => service = MockNotificationService());

  group('NotificationBloc', () {
    blocTest<NotificationBloc, _State>(
      'given [nothing], when [bloc] is called, then emits [nothing]',
      build: () => NotificationBloc(service),
      expect: () => [],
    );

    blocTest<NotificationBloc, _State>(
      'given [filter], when success [findByFilter], then emits [success state]',
      build: () => NotificationBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenAnswer((_) async => page);
        bloc.add(NotificationEvent.findByFilter(params: filter));
      },
      expect: () => [
        const _State.loading(),
        BlocState<PaginationResult<NotificationRes>, NotificationEvent>.success(
          data: page,
          event: NotificationEvent.findByFilter(params: filter),
        ),
      ],
    );

    blocTest<NotificationBloc, _State>(
      'given [filter], when failed [findByFilter], then emits [error state]',
      build: () => NotificationBloc(service),
      act: (bloc) {
        when(service.findByFilter(any)).thenThrow(appError);
        bloc.add(NotificationEvent.findByFilter(params: filter));
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    blocTest<NotificationBloc, _State>(
      'given [nothing], when success [findUnreadCount], then emits [success state]',
      build: () => NotificationBloc(service),
      act: (bloc) {
        when(service.findUnreadCount()).thenAnswer((_) async => 4);
        bloc.add(const NotificationEvent.findUnreadCount());
      },
      expect: () => [
        const BlocState<int, NotificationEvent>.success(
          data: 4,
          event: NotificationEvent.findUnreadCount(),
        ),
      ],
    );

    blocTest<NotificationBloc, _State>(
      'given [nothing], when failed [findUnreadCount], then emits [error state]',
      build: () => NotificationBloc(service),
      act: (bloc) {
        when(service.findUnreadCount()).thenThrow(appError);
        bloc.add(const NotificationEvent.findUnreadCount());
      },
      expect: () => [const _State.error(appError)],
    );

    blocTest<NotificationBloc, _State>(
      'given [id], when success [read], then emits [success state]',
      build: () => NotificationBloc(service),
      act: (bloc) {
        when(service.read('n1')).thenAnswer((_) async => notification);
        bloc.add(const NotificationEvent.read(id: 'n1'));
      },
      expect: () => [
        BlocState<NotificationRes, NotificationEvent>.success(
          data: notification,
          event: const NotificationEvent.read(id: 'n1'),
        ),
      ],
    );

    blocTest<NotificationBloc, _State>(
      'given [id], when failed [read], then emits [error state]',
      build: () => NotificationBloc(service),
      act: (bloc) {
        when(service.read('n1')).thenThrow(appError);
        bloc.add(const NotificationEvent.read(id: 'n1'));
      },
      expect: () => [const _State.error(appError)],
    );

    blocTest<NotificationBloc, _State>(
      'given [nothing], when success [readAll], then emits [success state]',
      build: () => NotificationBloc(service),
      act: (bloc) {
        when(service.readAll()).thenAnswer((_) async => 3);
        bloc.add(const NotificationEvent.readAll());
      },
      expect: () => [
        const _State.loading(),
        const BlocState<int, NotificationEvent>.success(
          data: 3,
          event: NotificationEvent.readAll(),
        ),
      ],
    );

    blocTest<NotificationBloc, _State>(
      'given [nothing], when failed [readAll], then emits [error state]',
      build: () => NotificationBloc(service),
      act: (bloc) {
        when(service.readAll()).thenThrow(appError);
        bloc.add(const NotificationEvent.readAll());
      },
      expect: () => [const _State.loading(), const _State.error(appError)],
    );

    test(
      'given [service], when [unreadCount], then exposes the shared count',
      () {
        final count = ValueNotifier<int>(2);
        when(service.unreadCount).thenReturn(count);

        expect(NotificationBloc(service).unreadCount.value, 2);
      },
    );
  });
}
