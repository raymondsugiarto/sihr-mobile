import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/router/app_route.dart';
import 'package:hr_mobile/src/router/app_router.dart';
import 'package:mockito/mockito.dart';

import '../../mock_response/mocks.mocks.dart';

void main() {
  late MockSessionService session;
  late AppRouter router;

  setUp(() {
    session = MockSessionService();
    router = AppRouter(session);
  });

  group('AppRouter', () {
    group('redirectFor', () {
      test(
        'given [signed out], when [private route], then redirects to sign-in',
        () {
          when(session.isSignedIn).thenReturn(false);

          expect(
            router.redirectFor(AppRoute.searchRoster.path),
            AppRoute.createSession.path,
          );
          expect(router.redirectFor('/unknown'), AppRoute.createSession.path);
        },
      );

      test('given [signed out], when [public route], then stays', () {
        when(session.isSignedIn).thenReturn(false);

        expect(router.redirectFor(AppRoute.forgotPasswordSession.path), isNull);
      });

      test(
        'given [signed in], when [public or unknown route], then goes home',
        () {
          when(session.isSignedIn).thenReturn(true);

          expect(
            router.redirectFor(AppRoute.createSession.path),
            AppRoute.clockAttendance.path,
          );
          expect(router.redirectFor('/unknown'), AppRoute.clockAttendance.path);
        },
      );

      test(
        'given [signed in and authorized], when [private route], then stays',
        () {
          when(session.isSignedIn).thenReturn(true);
          when(
            session.isAuthorizedForPermission('hr.roster.*'),
          ).thenReturn(true);

          expect(router.redirectFor(AppRoute.searchRoster.path), isNull);
        },
      );

      test(
        'given [signed in but not authorized], when [private route], then redirects to sign-in',
        () {
          when(session.isSignedIn).thenReturn(true);
          when(session.isAuthorizedForPermission(any)).thenReturn(false);

          expect(
            router.redirectFor(AppRoute.detailProfile.path),
            AppRoute.createSession.path,
          );
        },
      );
    });

    test(
      'given [AppRoute], when [meta], then every route has a kebab-case path',
      () {
        for (final route in AppRoute.values) {
          expect(route.path, matches(RegExp(r'^/[a-z]+(-[a-z]+)*$')));
          expect(AppRoute.fromPath(route.path), route);
          expect(route.title, isNotEmpty);
        }
      },
    );

    test('given [session], when [router], then builds a GoRouter', () {
      when(session.isSignedIn).thenReturn(false);

      expect(
        router.router.routeInformationProvider.value.uri.path,
        AppRoute.clockAttendance.path,
      );
    });
  });
}
