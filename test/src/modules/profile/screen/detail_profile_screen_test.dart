import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/bloc/bloc_state.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart';
import 'package:hr_mobile/src/core/modules/session/bloc/session_event.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart';
import 'package:hr_mobile/src/modules/notification/bloc/notification_event.dart';
import 'package:hr_mobile/src/modules/notification/widget/notification_bell_button.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_bloc.dart';
import 'package:hr_mobile/src/modules/profile/bloc/profile_event.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';
import 'package:hr_mobile/src/modules/profile/screen/detail_profile_screen.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _ProfileBloc
    extends MockBloc<ProfileEvent, BlocState<dynamic, ProfileEvent>>
    implements ProfileBloc {}

class _SessionBloc
    extends MockBloc<SessionEvent, BlocState<dynamic, SessionEvent>>
    implements SessionBloc {}

class _NotificationBloc
    extends MockBloc<NotificationEvent, BlocState<dynamic, NotificationEvent>>
    implements NotificationBloc {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ProfileEvent.findByID());
    registerFallbackValue(const NotificationEvent.findUnreadCount());
  });

  setUp(() {
    final profile = _ProfileBloc();
    final session = _SessionBloc();
    final notification = _NotificationBloc();
    whenListen(
      profile,
      const Stream<BlocState<dynamic, ProfileEvent>>.empty(),
      initialState: const BlocState<dynamic, ProfileEvent>.initial(),
    );
    whenListen(
      session,
      const Stream<BlocState<dynamic, SessionEvent>>.empty(),
      initialState: const BlocState<dynamic, SessionEvent>.initial(),
    );
    whenListen(
      notification,
      const Stream<BlocState<dynamic, NotificationEvent>>.empty(),
      initialState: const BlocState<dynamic, NotificationEvent>.initial(),
    );
    when(() => notification.unreadCount).thenReturn(ValueNotifier<int>(2));
    getIt
      ..registerSingleton<ProfileBloc>(profile)
      ..registerSingleton<SessionBloc>(session)
      ..registerSingleton<NotificationBloc>(notification);
  });

  tearDown(() async => getIt.reset());

  group('DetailProfileScreen', () {
    testWidgets(
      'given [profile screen], when [opened], then shows the notification bell with the unread count',
      (tester) async {
        await tester.pumpWidget(const MaterialApp(home: DetailProfileScreen()));

        expect(find.byType(NotificationBellButton), findsOneWidget);
        expect(find.text('2'), findsOneWidget);
      },
    );

    testWidgets(
      'given [loaded profile], when [Payslips tapped], then opens the payslip list',
      (tester) async {
        await getIt.unregister<ProfileBloc>();
        final profile = _ProfileBloc();
        whenListen(
          profile,
          const Stream<BlocState<dynamic, ProfileEvent>>.empty(),
          initialState: BlocState<ProfileRes, ProfileEvent>.success(
            data: ProfileRes.fake(),
            event: const ProfileEvent.findByID(),
          ),
        );
        getIt.registerSingleton<ProfileBloc>(profile);
        final router = GoRouter(
          routes: [
            GoRoute(path: '/', builder: (_, _) => const DetailProfileScreen()),
            GoRoute(
              path: AppRoute.searchPayslip.path,
              builder: (_, _) => const Text('payslips'),
            ),
          ],
        );
        await tester.pumpWidget(MaterialApp.router(routerConfig: router));

        await tester.scrollUntilVisible(
          find.text('profile.detail.payslips'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('profile.detail.payslips'));
        await tester.pumpAndSettle();

        expect(find.text('payslips'), findsOneWidget);
      },
    );
  });
}
