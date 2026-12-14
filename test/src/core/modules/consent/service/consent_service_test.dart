import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_create_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_filter_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_res.dart';
import 'package:hr_mobile/src/core/modules/consent/service/consent_service.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_meta.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockConsentRepository repository;
  late MockConsentRepositoryLocal local;
  late MockSessionService session;
  late ConsentService service;
  final current = SessionRes.fake();

  PaginationResult<ConsentRes> page(List<ConsentRes> items) => PaginationResult(
    items: items,
    pagination: PaginationMeta(
      page: 1,
      pageSize: 100,
      totalItems: items.length,
      totalPages: 1,
    ),
  );

  setUp(() {
    repository = MockConsentRepository();
    local = MockConsentRepositoryLocal();
    session = MockSessionService();
    service = ConsentService(repository, local, session);
    when(session.current).thenReturn(current);
    when(local.updateLocation(any, any)).thenAnswer((_) async {});
  });

  group('ConsentService', () {
    group('check', () {
      test(
        'given [cached consent], when [check], then true without a request',
        () async {
          when(local.findLocation(current.user.id)).thenReturn('2026-12');

          expect(await service.check(), isTrue);
          verifyNever(repository.findByFilter(any));
        },
      );

      test(
        'given [server has location], when [check], then true and caches it',
        () async {
          when(local.findLocation(any)).thenReturn(null);
          when(repository.findByFilter(any)).thenAnswer(
            (_) async => ApiResponse.fake(
              fakeContentGenerator: () => page([ConsentRes.fake()]),
            ),
          );

          expect(await service.check(), isTrue);
          verify(local.updateLocation(current.user.id, '2026-12')).called(1);
          final sent =
              verify(repository.findByFilter(captureAny)).captured.single
                  as ConsentFilterReq;
          expect(sent.pageSize, 100);
        },
      );

      test('given [no location item], when [check], then false', () async {
        when(local.findLocation(any)).thenReturn(null);
        when(repository.findByFilter(any)).thenAnswer(
          (_) async => ApiResponse.fake(
            fakeContentGenerator: () =>
                page([ConsentRes.fake()..kind = 'marketing']),
          ),
        );

        expect(await service.check(), isFalse);
        verifyNever(local.updateLocation(any, any));
      });

      test(
        'given [signed out], when [check], then uses an empty user key',
        () async {
          when(session.current).thenReturn(null);
          when(local.findLocation('')).thenReturn('2026-12');

          expect(await service.check(), isTrue);
        },
      );

      test(
        'given [request fails], when failed [check], then throws AppError',
        () async {
          when(local.findLocation(any)).thenReturn(null);
          when(repository.findByFilter(any)).thenThrow(Exception('500'));

          expect(() => service.check(), throwsA(isA<AppError>()));
        },
      );
    });

    group('accept', () {
      test(
        'given [nothing], when success [accept], then posts the location consent and caches it',
        () async {
          final consent = ConsentRes.fake();
          when(repository.create(any)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => consent),
          );

          expect(await service.accept(), consent);
          final sent =
              verify(repository.create(captureAny)).captured.single
                  as ConsentCreateReq;
          expect(sent.kind, 'location');
          expect(sent.policyVersion, '2026-12');
          verify(local.updateLocation(current.user.id, '2026-12')).called(1);
        },
      );

      test(
        'given [nothing], when failed [accept], then throws AppError',
        () async {
          when(repository.create(any)).thenThrow(Exception('500'));

          expect(() => service.accept(), throwsA(isA<AppError>()));
          verifyNever(local.updateLocation(any, any));
        },
      );
    });
  });
}
