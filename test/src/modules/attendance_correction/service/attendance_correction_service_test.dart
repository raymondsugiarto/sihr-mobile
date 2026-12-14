import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_create_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance_correction/model/attendance_correction_res.dart';
import 'package:hr_mobile/src/modules/attendance_correction/service/attendance_correction_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

void main() {
  late MockAttendanceCorrectionRepository repository;
  late AttendanceCorrectionService service;
  final filter = AttendanceCorrectionFilterReq.fake();
  final req = AttendanceCorrectionCreateReq.fake();

  setUp(() {
    repository = MockAttendanceCorrectionRepository();
    service = AttendanceCorrectionService(repository);
  });

  group('AttendanceCorrectionService', () {
    group('findByFilter', () {
      test(
        'given [filter], when success [findByFilter], then unwraps data',
        () async {
          final page = PaginationResult.fake<AttendanceCorrectionRes>(
            fakeContentGenerator: AttendanceCorrectionRes.fake,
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

    group('create', () {
      test('given [req], when success [create], then completes', () async {
        when(repository.create(req)).thenAnswer((_) async {});

        await service.create(req);

        verify(repository.create(req)).called(1);
      });

      test('given [req], when failed [create], then throws AppError', () async {
        when(repository.create(req)).thenThrow(Exception('422'));

        expect(() => service.create(req), throwsA(isA<AppError>()));
      });
    });

    group('cancel', () {
      test('given [id], when success [cancel], then completes', () async {
        when(repository.cancel('c1')).thenAnswer((_) async {});

        await service.cancel('c1');

        verify(repository.cancel('c1')).called(1);
      });

      test('given [id], when failed [cancel], then throws AppError', () async {
        when(repository.cancel('c1')).thenThrow(Exception('409'));

        expect(() => service.cancel('c1'), throwsA(isA<AppError>()));
      });
    });
  });
}
