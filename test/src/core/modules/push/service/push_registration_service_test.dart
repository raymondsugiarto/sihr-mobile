import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_create_req.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_res.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_unregister_req.dart';
import 'package:hr_mobile/src/core/modules/push/service/push_registration_service.dart';
import 'package:hr_mobile/src/core/modules/push/service/push_token_source.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mocks.mocks.dart';

class _FakeTokenSource implements PushTokenSource {
  String? token;
  bool throwOnRead = false;
  final StreamController<String> refresh = StreamController<String>.broadcast();

  @override
  Future<String?> currentToken() async {
    if (throwOnRead) {
      throw StateError('no token');
    }
    return token;
  }

  @override
  Stream<String> get onTokenRefresh => refresh.stream;
}

const _token = 'push-token-0123456789';

void main() {
  late MockDeviceRepository devices;
  late MockSessionRepository sessionRepository;
  late MockSessionRepositoryLocal sessionLocal;
  late SessionService session;
  late _FakeTokenSource source;
  late PushRegistrationService service;

  setUp(() {
    devices = MockDeviceRepository();
    sessionRepository = MockSessionRepository();
    sessionLocal = MockSessionRepositoryLocal();
    session = SessionService(sessionRepository, sessionLocal);
    source = _FakeTokenSource()..token = _token;
    service = PushRegistrationService(devices, source, session);
    when(sessionLocal.findDeviceId()).thenAnswer((_) async => 'device-1');
    when(sessionLocal.update(any)).thenAnswer((_) async {});
    when(sessionLocal.updateCompanyCode(any)).thenAnswer((_) async {});
    when(sessionLocal.delete()).thenAnswer((_) async {});
    when(sessionRepository.delete(any)).thenAnswer((_) async {});
    when(devices.create(any)).thenAnswer(
      (_) async => ApiResponse.fake(fakeContentGenerator: DeviceRes.fake),
    );
    when(devices.unregister(any)).thenAnswer((_) async {});
  });

  tearDown(() => source.refresh.close());

  Future<void> signIn() async {
    final fake = SessionRes.fake();
    when(sessionRepository.create(any)).thenAnswer(
      (_) async => ApiResponse.fake(fakeContentGenerator: () => fake),
    );
    await session.create(SessionCreateReq.fake());
    await pumpEventQueue();
  }

  DeviceCreateReq sent() =>
      verify(devices.create(captureAny)).captured.last as DeviceCreateReq;

  group('PushRegistrationService', () {
    group('start', () {
      test(
        'given [signed out], when [start], then registers nothing',
        () async {
          service.start();
          await pumpEventQueue();

          verifyNever(devices.create(any));
        },
      );

      test(
        'given [already signed in], when [start], then registers the token',
        () async {
          await signIn();

          service.start();
          await pumpEventQueue();

          final req = sent();
          expect(req.token, _token);
          expect(req.platform, 'android');
          expect(req.appVersion, isNull);
        },
      );

      test(
        'given [started twice], when [sign in], then registers once',
        () async {
          service
            ..start()
            ..start();

          await signIn();

          verify(devices.create(any)).called(1);
        },
      );

      test(
        'given [signed out then in], when [start], then registers after sign-in',
        () async {
          service.start();
          await signIn();

          expect(sent().token, _token);
        },
      );

      test(
        'given [session notifies again for the same user], when [listener], then does not re-register',
        () async {
          service.start();
          await signIn();

          session.notifyListeners();
          await pumpEventQueue();

          verify(devices.create(any)).called(1);
        },
      );

      test(
        'given [signed in], when [sign-out then new sign-in], then registers again',
        () async {
          service.start();
          await signIn();

          await session.expire();
          await signIn();

          verify(devices.create(any)).called(2);
        },
      );
    });

    group('register', () {
      test('given [iOS], when [register], then sends platform ios', () async {
        service.isIosOverride = true;

        await service.register();

        expect(sent().platform, 'ios');
      });

      test(
        'given [no token yet], when [register], then sends nothing',
        () async {
          source.token = null;

          await service.register();

          verifyNever(devices.create(any));
        },
      );

      test(
        'given [token too short], when [register], then sends nothing',
        () async {
          source.token = 'short';

          await service.register();

          verifyNever(devices.create(any));
        },
      );

      test(
        'given [token too long], when [register], then sends nothing',
        () async {
          source.token = 't' * (PushRegistrationService.maxTokenLength + 1);

          await service.register();

          verifyNever(devices.create(any));
        },
      );

      test(
        'given [backend failure], when failed [register], then swallows it and retries on the next session change',
        () async {
          when(devices.create(any)).thenThrow(Exception('500'));
          service.start();
          await signIn();
          when(devices.create(any)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: DeviceRes.fake),
          );

          session.notifyListeners();
          await pumpEventQueue();

          verify(devices.create(any)).called(2);
        },
      );

      test(
        'given [token source throws], when failed [register], then swallows it',
        () async {
          source.throwOnRead = true;

          await service.register();

          verifyNever(devices.create(any));
        },
      );
    });

    group('token refresh', () {
      test(
        'given [signed in], when [token refreshed], then sends the new token',
        () async {
          service.start();
          await signIn();

          source.refresh.add('refreshed-token-0123456789');
          await pumpEventQueue();

          expect(sent().token, 'refreshed-token-0123456789');
        },
      );

      test(
        'given [signed in], when [invalid token refreshed], then ignores it',
        () async {
          service.start();
          await signIn();

          source.refresh.add('x');
          await pumpEventQueue();

          verify(devices.create(any)).called(1);
        },
      );

      test(
        'given [signed out], when [token refreshed], then ignores it',
        () async {
          await service.register();
          verify(devices.create(any)).called(1);

          source.refresh.add('refreshed-token-0123456789');
          await pumpEventQueue();

          verifyNever(devices.create(any));
        },
      );

      test(
        'given [backend failure], when [token refreshed], then swallows it',
        () async {
          service.start();
          await signIn();
          when(devices.create(any)).thenThrow(Exception('500'));

          source.refresh.add('refreshed-token-0123456789');
          await pumpEventQueue();

          verify(devices.create(any)).called(2);
        },
      );

      test(
        'given [unregistered], when [token refreshed], then stops listening',
        () async {
          service.start();
          await signIn();
          await service.unregister();

          source.refresh.add('refreshed-token-0123456789');
          await pumpEventQueue();

          verify(devices.create(any)).called(1);
        },
      );
    });

    group('unregister', () {
      test(
        'given [registered token], when [sign-out], then unregisters before the session ends',
        () async {
          service.start();
          await signIn();

          await session.delete();

          final req =
              verify(devices.unregister(captureAny)).captured.single
                  as DeviceUnregisterReq;
          expect(req.token, _token);
          expect(session.isSignedIn, isFalse);
        },
      );

      test(
        'given [nothing registered], when [unregister], then uses the source token',
        () async {
          await service.unregister();

          verify(devices.unregister(any)).called(1);
        },
      );

      test('given [no token], when [unregister], then sends nothing', () async {
        source.token = null;

        await service.unregister();

        verifyNever(devices.unregister(any));
      });

      test(
        'given [backend failure], when failed [unregister], then sign-out still completes',
        () async {
          when(devices.unregister(any)).thenThrow(Exception('500'));
          service.start();
          await signIn();

          await session.delete();

          expect(session.isSignedIn, isFalse);
        },
      );

      test(
        'given [token source throws], when failed [unregister], then swallows it',
        () async {
          source.throwOnRead = true;

          await service.unregister();

          verifyNever(devices.unregister(any));
        },
      );
    });
  });
}
