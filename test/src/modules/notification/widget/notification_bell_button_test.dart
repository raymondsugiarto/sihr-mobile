import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/modules/notification/widget/notification_bell_button.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockNotificationBloc
    extends MockBloc<NotificationEvent, BlocState<dynamic, NotificationEvent>>
    implements NotificationBloc {}

void main() {
  late MockNotificationBloc bloc;
  late ValueNotifier<int> count;

  setUpAll(
    () => registerFallbackValue(const NotificationEvent.findUnreadCount()),
  );

  setUp(() {
    bloc = MockNotificationBloc();
    count = ValueNotifier<int>(0);
    whenListen(
      bloc,
      const Stream<BlocState<dynamic, NotificationEvent>>.empty(),
      initialState: const BlocState<dynamic, NotificationEvent>.initial(),
    );
    when(() => bloc.unreadCount).thenReturn(count);
    getIt.registerSingleton<NotificationBloc>(bloc);
  });

  tearDown(() async => getIt.reset());

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    MaterialApp.router(
      routerConfig: GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => Scaffold(
              appBar: AppBar(actions: const [NotificationBellButton()]),
            ),
          ),
          GoRoute(
            path: AppRoute.searchNotification.path,
            builder: (ctx, _) => Scaffold(
              body: TextButton(onPressed: ctx.pop, child: const Text('inbox')),
            ),
          ),
        ],
      ),
    ),
  );

  group('NotificationBellButton', () {
    testWidgets(
      'given [no unread], when [shown], then hides the badge and loads the count',
      (tester) async {
        await pump(tester);

        expect(find.byType(Badge), findsOneWidget);
        expect(find.text('0'), findsNothing);
        expect(find.byTooltip('notification.bell.label'), findsOneWidget);
        verify(
          () => bloc.add(const NotificationEvent.findUnreadCount()),
        ).called(1);
      },
    );

    testWidgets(
      'given [unread count], when [it changes], then the badge follows',
      (tester) async {
        await pump(tester);

        count.value = 3;
        await tester.pump();
        expect(find.text('3'), findsOneWidget);
        expect(
          find.byTooltip('notification.bell.label_unread'),
          findsOneWidget,
        );

        count.value = 120;
        await tester.pump();
        expect(find.text('99+'), findsOneWidget);
      },
    );

    testWidgets(
      'given [app resumed], when [lifecycle changes], then refreshes the count',
      (tester) async {
        await pump(tester);

        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );

        verify(
          () => bloc.add(const NotificationEvent.findUnreadCount()),
        ).called(2);
      },
    );

    testWidgets(
      'given [bell], when [tapped and list closed], then opens the list and refreshes',
      (tester) async {
        await pump(tester);

        await tester.tap(find.byType(IconButton));
        await tester.pumpAndSettle();
        expect(find.text('inbox'), findsOneWidget);

        await tester.tap(find.text('inbox'));
        await tester.pumpAndSettle();

        verify(
          () => bloc.add(const NotificationEvent.findUnreadCount()),
        ).called(2);
      },
    );

    testWidgets(
      'given [bell removed], when [lifecycle resumes], then no longer refreshes',
      (tester) async {
        await pump(tester);
        await tester.pumpWidget(const SizedBox());

        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );

        verify(
          () => bloc.add(const NotificationEvent.findUnreadCount()),
        ).called(1);
      },
    );
  });
}
