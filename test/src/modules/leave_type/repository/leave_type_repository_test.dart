import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';
import 'package:hr_mobile/src/modules/leave_type/repository/leave_type_repository.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mock_raw_response.dart';
import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockDio dio;
  late LeaveTypeRepository repository;

  setUp(() {
    dio = MockDio();
    repository = LeaveTypeRepository(dio);
  });

  group('LeaveTypeRepository', () {
    group('findByFilter', () {
      final filter = LeaveTypeFilterReq.fake();
      final page = PaginationResult.fake<LeaveTypeRes>(
        fakeContentGenerator: LeaveTypeRes.fake,
      );

      test(
        'given [LeaveTypeFilterReq], when success [findByFilter], then returns types',
        () async {
          when(
            dio.get('/leave-types', queryParameters: filter.toJson()),
          ).thenAnswer(
            (_) async =>
                mockRawResponse(data: envelope(page.toJson((t) => t.toJson()))),
          );

          final result = await repository.findByFilter(filter);

          expect(result.data.items.first.id, page.items.first.id);
          expect(result.data.items.first.allowHalfDay, isTrue);
          expect(filter.toJson(), {
            'activeOnly': true,
            'page': 1,
            'pageSize': 100,
          });
        },
      );

      test(
        'given [LeaveTypeFilterReq], when failed [findByFilter], then throws ApiErrorResponse',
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
  });
}
