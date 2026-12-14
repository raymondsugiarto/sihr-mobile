import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_create_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_filter_req.dart';
import 'package:hr_mobile/src/core/modules/consent/model/consent_res.dart';
import 'package:hr_mobile/src/core/modules/consent/repository/consent_repository.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:mockito/mockito.dart';

import '../../../../../mock_response/mock_raw_response.dart';
import '../../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late ConsentRepository repository;

  setUp(() {
    dio = MockDio();
    repository = ConsentRepository(dio);
  });

  group('ConsentRepository', () {
    group('findByFilter', () {
      final filter = ConsentFilterReq.fake();
      final page = PaginationResult.fake<ConsentRes>(
        fakeContentGenerator: ConsentRes.fake,
      );

      test(
        'given [filter], when success [findByFilter], then returns consents',
        () async {
          when(
            dio.get('/consents/me', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async =>
                mockRawResponse(data: envelope(page.toJson((r) => r.toJson()))),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.items.first.id, page.items.first.id);
        },
      );

      test(
        'given [filter], when failed [findByFilter], then throws ApiErrorResponse',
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

    group('create', () {
      final req = ConsentCreateReq.location();

      test(
        'given [req], when success [create], then posts the JSON body',
        () async {
          final consent = ConsentRes.fake();
          when(dio.post('/consents', data: req.toJson())).thenAnswer(
            (_) async => mockRawResponse(
              statusCode: 201,
              data: envelope(consent.toJson()),
            ),
          );

          expect((await repository.create(req)).data.id, consent.id);
        },
      );

      test(
        'given [req], when failed [create], then throws ApiErrorResponse',
        () async {
          when(
            dio.post(any, data: anyNamed('data')),
          ).thenThrow(mockDioError(statusCode: 422));

          expect(
            () => repository.create(req),
            throwsA(isA<ApiErrorResponse>()),
          );
        },
      );
    });
  });
}
