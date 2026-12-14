import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_filter_req.dart';
import 'package:hr_mobile/src/modules/leave_type/model/leave_type_res.dart';
import 'package:hr_mobile/src/modules/leave_type/service/leave_type_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockLeaveTypeRepository repository;
  late LeaveTypeService service;
  final filter = LeaveTypeFilterReq.fake();

  setUp(() {
    repository = MockLeaveTypeRepository();
    service = LeaveTypeService(repository);
  });

  group('LeaveTypeService', () {
    group('findByFilter', () {
      test(
        'given [filter], when success [findByFilter], then unwraps data',
        () async {
          final page = PaginationResult.fake<LeaveTypeRes>(
            fakeContentGenerator: LeaveTypeRes.fake,
          );
          when(repository.findByFilter(filter)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => page),
          );

          expect(await service.findByFilter(filter), page);
        },
      );

      test(
        'given [filter], when failed [findByFilter], then throws AppError',
        () async {
          when(repository.findByFilter(filter)).thenThrow(Exception('500'));

          expect(() => service.findByFilter(filter), throwsA(isA<AppError>()));
        },
      );
    });
  });
}
