import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/modules/session/model/password_forgot_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:hr_mobile/src/core/modules/session/model/token_res.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockSessionRepository repository;
  late MockSessionRepositoryLocal local;
  late SessionService service;
  late int notified;

  setUp(() {
    repository = MockSessionRepository();
    local = MockSessionRepositoryLocal();
    service = SessionService(repository, local);
    notified = 0;
    service.addListener(() => notified++);
    when(local.findDeviceId()).thenAnswer((_) async => 'device-1');
    when(local.update(any)).thenAnswer((_) async {});
    when(local.updateCompanyCode(any)).thenAnswer((_) async {});
    when(local.delete()).thenAnswer((_) async {});
    when(repository.delete(any)).thenAnswer((_) async {});
  });

  Future<SessionRes> signIn() async {
    final session = SessionRes.fake();
    when(repository.create(any)).thenAnswer(
      (_) async => ApiResponse.fake(fakeContentGenerator: () => session),
    );
    return service.create(SessionCreateReq.fake());
  }

  group('SessionService', () {
    group('addSignOutHook', () {
      test(
        'given [hooks], when [delete], then runs them while still signed in and survives a failing hook',
        () async {
          await signIn();
          final signedInDuringHook = <bool>[];
          service
            ..addSignOutHook(() async => throw StateError('hook failed'))
            ..addSignOutHook(
              () async => signedInDuringHook.add(service.isSignedIn),
            );

          await service.delete();

          expect(signedInDuringHook, [true]);
          expect(service.isSignedIn, isFalse);
        },
      );

      test(
        'given [hook], when [expire], then does not run (the token is already invalid)',
        () async {
          await signIn();
          var calls = 0;
          service.addSignOutHook(() async => calls++);

          await service.expire();

          expect(calls, 0);
        },
      );
    });

    group('load', () {
      test('given [stored session], when [load], then restores it', () async {
        final session = SessionRes.fake();
        when(local.findByID()).thenAnswer((_) async => session);

        await service.load();

        expect(service.isSignedIn, isTrue);
        expect(service.accessToken, session.accessToken);
      });
    });

    group('create', () {
      test(
        'given [employee account], when success [create], then stores and notifies',
        () async {
          final session = await signIn();

          expect(service.current, session);
          expect(notified, 1);
          final sent =
              verify(repository.create(captureAny)).captured.single
                  as SessionCreateReq;
          expect(sent.deviceId, 'device-1');
          verify(local.update(session)).called(1);
          verify(local.updateCompanyCode(session.tenant.code)).called(1);
        },
      );

      test(
        'given [account without employee], when [create], then revokes and throws notAnEmployee',
        () async {
          final session = SessionRes.fake()..user.employeeId = null;
          when(repository.create(any)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => session),
          );

          await expectLater(
            service.create(SessionCreateReq.fake()),
            throwsA(const AppError(AppErrorType.notAnEmployee)),
          );
          verify(repository.delete(any)).called(1);
          expect(service.isSignedIn, isFalse);
        },
      );

      test(
        'given [bad credentials], when failed [create], then throws AppError',
        () async {
          when(repository.create(any)).thenThrow(Exception('401'));

          expect(
            () => service.create(SessionCreateReq.fake()),
            throwsA(isA<AppError>()),
          );
        },
      );
    });

    group('refresh', () {
      test(
        'given [session], when success [refresh], then rotates tokens once for concurrent calls',
        () async {
          await signIn();
          final token = TokenRes.fake();
          when(repository.refresh(any)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => token),
          );

          final results = await Future.wait([
            service.refresh(),
            service.refresh(),
          ]);

          expect(results, [token.accessToken, token.accessToken]);
          expect(service.current?.refreshToken, token.refreshToken);
          verify(repository.refresh(any)).called(1);
        },
      );

      test(
        'given [no session], when [refresh], then throws sessionExpired',
        () async {
          expect(
            service.refresh,
            throwsA(const AppError(AppErrorType.sessionExpired)),
          );
        },
      );

      test(
        'given [rejected refresh], when failed [refresh], then ends the session',
        () async {
          await signIn();
          when(repository.refresh(any)).thenThrow(Exception('401'));

          await expectLater(
            service.refresh(),
            throwsA(const AppError(AppErrorType.sessionExpired)),
          );
          expect(service.isSignedIn, isFalse);
          verify(local.delete()).called(1);
        },
      );
    });

    group('delete', () {
      test(
        'given [session], when [delete], then revokes and clears even if the server fails',
        () async {
          await signIn();
          when(repository.delete(any)).thenThrow(Exception('offline'));

          await service.delete();

          expect(service.isSignedIn, isFalse);
          verify(local.delete()).called(1);
        },
      );

      test(
        'given [no session], when [delete], then only clears locally',
        () async {
          await service.delete();

          verifyNever(repository.delete(any));
          verify(local.delete()).called(1);
        },
      );
    });

    group('forgotPassword', () {
      test(
        'given [PasswordForgotReq], when success [forgotPassword], then completes',
        () async {
          when(repository.forgotPassword(any)).thenAnswer((_) async {});

          await service.forgotPassword(PasswordForgotReq.fake());

          verify(repository.forgotPassword(any)).called(1);
        },
      );

      test(
        'given [PasswordForgotReq], when failed [forgotPassword], then throws AppError',
        () async {
          when(repository.forgotPassword(any)).thenThrow(Exception('429'));

          expect(
            () => service.forgotPassword(PasswordForgotReq.fake()),
            throwsA(isA<AppError>()),
          );
        },
      );
    });

    test(
      'given [local values], when [findCompanyCode/findDeviceId], then delegates',
      () async {
        when(local.findCompanyCode()).thenReturn('ACME');

        expect(service.findCompanyCode(), 'ACME');
        expect(await service.findDeviceId(), 'device-1');
      },
    );

    group('isAuthorizedForPermission', () {
      test(
        'given [public route], when [isAuthorizedForPermission], then allows',
        () {
          expect(service.isAuthorizedForPermission(null), isTrue);
        },
      );

      test(
        'given [signed out], when [isAuthorizedForPermission], then denies',
        () {
          expect(service.isAuthorizedForPermission('hr.attendance.*'), isFalse);
        },
      );

      test(
        'given [employee], when [isAuthorizedForPermission], then allows employee features only',
        () async {
          await signIn();

          expect(service.isAuthorizedForPermission('hr.attendance.*'), isTrue);
          expect(service.isAuthorizedForPermission('hr.leave.*'), isTrue);
          expect(service.isAuthorizedForPermission('hr.overtime.*'), isTrue);
          expect(service.isAuthorizedForPermission('hr.payslip.*'), isTrue);
          expect(service.isAuthorizedForPermission('hr.payroll.*'), isFalse);
        },
      );

      test(
        'given [user without employee], when [isAuthorizedForPermission], then denies',
        () async {
          await signIn();
          service.current!.user.employeeId = null;

          expect(service.isAuthorizedForPermission('hr.attendance.*'), isFalse);
        },
      );
    });
  });
}
