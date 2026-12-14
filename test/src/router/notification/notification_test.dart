import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/modules/notification/screen/search_notification_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/notification/notification.dart';
import 'package:material_ui/material_ui.dart';

class _Bloc
    extends MockBloc<NotificationEvent, BlocState<dynamic, NotificationEvent>>
    implements NotificationBloc {}

void main() {
  setUp(() {
    final bloc = _Bloc();
    whenListen(
      bloc,
      const Stream<BlocState<dynamic, NotificationEvent>>.empty(),
      initialState: const BlocState<dynamic, NotificationEvent>.initial(),
    );
    getIt.registerFactory<NotificationBloc>(() => bloc);
  });

  tearDown(() => getIt.reset());

  group('notificationRoutes', () {
    testWidgets('given [search path], when [opened], then builds the list', (
      tester,
    ) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (_, _) => const SizedBox()),
          ...notificationRoutes,
        ],
      );
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      unawaited(router.push<void>(AppRoute.searchNotification.path));
      await tester.pump();
      await tester.pump();

      expect(find.byType(SearchNotificationScreen), findsOneWidget);
    });
  });
}
