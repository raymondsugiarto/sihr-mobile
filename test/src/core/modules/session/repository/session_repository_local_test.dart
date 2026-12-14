import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:hr_mobile/src/core/modules/session/repository/session_repository_local.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockFlutterSecureStorage storage;
  late SharedPreferences preferences;
  late SessionRepositoryLocal repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
    storage = MockFlutterSecureStorage();
    repository = SessionRepositoryLocal(storage, preferences);
  });

  group('SessionRepositoryLocal', () {
    group('findByID', () {
      test(
        'given [stored session], when [findByID], then returns it',
        () async {
          final session = SessionRes.fake();
          when(
            storage.read(key: SessionRepositoryLocal.sessionKey),
          ).thenAnswer((_) async => jsonEncode(session.toJson()));

          final result = await repository.findByID();

          expect(result?.refreshToken, session.refreshToken);
        },
      );

      test(
        'given [nothing stored], when [findByID], then returns null',
        () async {
          when(
            storage.read(key: SessionRepositoryLocal.sessionKey),
          ).thenAnswer((_) async => null);

          expect(await repository.findByID(), isNull);
        },
      );

      test(
        'given [corrupt value], when [findByID], then clears it and returns null',
        () async {
          when(
            storage.read(key: SessionRepositoryLocal.sessionKey),
          ).thenAnswer((_) async => '{not json');
          when(
            storage.delete(key: SessionRepositoryLocal.sessionKey),
          ).thenAnswer((_) async {});

          expect(await repository.findByID(), isNull);
          verify(
            storage.delete(key: SessionRepositoryLocal.sessionKey),
          ).called(1);
        },
      );
    });

    test(
      'given [session], when [update/delete], then writes and removes the secure value',
      () async {
        final session = SessionRes.fake();
        when(
          storage.write(key: anyNamed('key'), value: anyNamed('value')),
        ).thenAnswer((_) async {});
        when(storage.delete(key: anyNamed('key'))).thenAnswer((_) async {});

        await repository.update(session);
        await repository.delete();

        verify(
          storage.write(
            key: SessionRepositoryLocal.sessionKey,
            value: jsonEncode(session.toJson()),
          ),
        ).called(1);
        verify(
          storage.delete(key: SessionRepositoryLocal.sessionKey),
        ).called(1);
      },
    );

    group('findDeviceId', () {
      test(
        'given [existing id], when [findDeviceId], then returns it',
        () async {
          when(
            storage.read(key: SessionRepositoryLocal.deviceIdKey),
          ).thenAnswer((_) async => 'device-1');

          expect(await repository.findDeviceId(), 'device-1');
          verifyNever(
            storage.write(key: anyNamed('key'), value: anyNamed('value')),
          );
        },
      );

      test(
        'given [no id], when [findDeviceId], then creates and stores one',
        () async {
          when(
            storage.read(key: SessionRepositoryLocal.deviceIdKey),
          ).thenAnswer((_) async => null);
          when(
            storage.write(key: anyNamed('key'), value: anyNamed('value')),
          ).thenAnswer((_) async {});

          final id = await repository.findDeviceId();

          expect(id, hasLength(36));
          verify(
            storage.write(key: SessionRepositoryLocal.deviceIdKey, value: id),
          ).called(1);
        },
      );
    });

    test(
      'given [company code], when [updateCompanyCode], then [findCompanyCode] returns it',
      () async {
        expect(repository.findCompanyCode(), isNull);

        await repository.updateCompanyCode('ACME');

        expect(repository.findCompanyCode(), 'ACME');
      },
    );
  });
}
