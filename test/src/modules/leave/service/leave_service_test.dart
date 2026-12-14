import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_error_detail.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/service/leave_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';

ApiErrorResponse _api(
  int status, {
  String message = 'failed',
  List<ApiErrorDetail> errors = const [],
}) => ApiErrorResponse(
  code: status == 409 ? 'CONFLICT' : 'VALIDATION_ERROR',
  message: message,
  errors: errors,
  statusCode: status,
);

ApiErrorResponse _field(String field, String message) => _api(
  422,
  errors: [ApiErrorDetail(field: field, message: message)],
);

void main() {
  late MockLeaveRepository repository;
  late LeaveService service;
  final filter = LeaveRequestFilterReq.fake();
  final req = LeaveRequestCreateReq.fake();
  final request = LeaveRequestRes.fake();

  setUp(() {
    repository = MockLeaveRepository();
    service = LeaveService(repository);
  });

  group('LeaveService', () {
    group('findByFilter', () {
      test(
        'given [filter], when success [findByFilter], then unwraps data',
        () async {
          final page = PaginationResult.fake<LeaveRequestRes>(
            fakeContentGenerator: LeaveRequestRes.fake,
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

    group('findByID', () {
      test('given [id], when success [findByID], then unwraps data', () async {
        when(repository.findByID('l1')).thenAnswer(
          (_) async => ApiResponse.fake(fakeContentGenerator: () => request),
        );

        expect(await service.findByID('l1'), request);
      });

      test(
        'given [id], when failed [findByID], then throws AppError',
        () async {
          when(repository.findByID('l1')).thenThrow(Exception('404'));

          expect(() => service.findByID('l1'), throwsA(isA<AppError>()));
        },
      );
    });

    group('create', () {
      test(
        'given [req], when success [create], then returns the request',
        () async {
          when(repository.create(req)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => request),
          );

          expect(await service.create(req), request);
        },
      );

      test('given [req], when failed [create], then throws AppError', () async {
        when(repository.create(req)).thenThrow(Exception('500'));

        expect(() => service.create(req), throwsA(isA<AppError>()));
      });

      test(
        'given [overlap conflict], when failed [create], then throws the overlap message',
        () async {
          when(repository.create(req)).thenThrow(
            _api(
              409,
              message: 'overlaps with an existing leave request on 2026-11-10',
            ),
          );

          await expectLater(
            service.create(req),
            throwsA(
              isA<AppError>().having(
                (e) => e.type,
                'type',
                AppErrorType.leaveOverlap,
              ),
            ),
          );
        },
      );
    });

    group('cancel', () {
      test('given [id], when success [cancel], then completes', () async {
        when(repository.cancel('l1')).thenAnswer((_) async {});

        await service.cancel('l1');

        verify(repository.cancel('l1')).called(1);
      });

      test('given [id], when failed [cancel], then throws AppError', () async {
        when(repository.cancel('l1')).thenThrow(Exception('500'));

        expect(() => service.cancel('l1'), throwsA(isA<AppError>()));
      });

      test(
        'given [already reviewed], when failed [cancel], then throws the not cancellable message',
        () async {
          when(repository.cancel('l1')).thenThrow(_api(409));

          await expectLater(
            service.cancel('l1'),
            throwsA(
              isA<AppError>().having(
                (e) => e.type,
                'type',
                AppErrorType.leaveNotCancellable,
              ),
            ),
          );
        },
      );
    });

    group('downloadAttachment', () {
      test(
        'given [id], when success [downloadAttachment], then returns bytes',
        () async {
          final bytes = Uint8List.fromList([1, 2]);
          when(
            repository.downloadAttachment('l1'),
          ).thenAnswer((_) async => bytes);

          expect(await service.downloadAttachment('l1'), bytes);
        },
      );

      test(
        'given [id], when failed [downloadAttachment], then throws AppError',
        () async {
          when(repository.downloadAttachment('l1')).thenThrow(Exception('404'));

          expect(
            () => service.downloadAttachment('l1'),
            throwsA(isA<AppError>()),
          );
        },
      );
    });

    group('mapCreateError', () {
      final cases = <String, (Object, AppErrorType)>{
        '409 overlap': (
          _api(409, message: 'Overlaps with x'),
          AppErrorType.leaveOverlap,
        ),
        '409 stale balance': (
          _api(409, message: 'the leave balance for 2026 no longer matches'),
          AppErrorType.leaveBalanceChanged,
        ),
        'insufficient balance': (
          _field('days', 'insufficient Annual balance for 2026'),
          AppErrorType.leaveInsufficientBalance,
        ),
        'no balance allocated': (
          _field('leaveTypeId', 'no Annual balance is allocated for 2026'),
          AppErrorType.leaveNoBalance,
        ),
        'type unavailable': (
          _field('leaveTypeId', 'leave type is not active'),
          AppErrorType.leaveTypeUnavailable,
        ),
        'attachment required': (
          _field('file', 'an attachment is required for this leave type'),
          AppErrorType.leaveAttachmentRequired,
        ),
        'attachment invalid': (
          _field('file', 'attachment must be a PDF, JPEG or PNG'),
          AppErrorType.leaveAttachmentInvalid,
        ),
        'no working days': (
          _field('startDate', 'the selected dates contain no working days'),
          AppErrorType.leaveNoWorkingDays,
        ),
        'start too early': (
          _field('startDate', 'cannot be earlier than 2026-10-01'),
          AppErrorType.leaveStartTooEarly,
        ),
        'end before start': (
          _field('endDate', 'must not be before startDate'),
          AppErrorType.leaveDateRange,
        ),
        'start half day': (
          _field('startHalfDay', 'this leave type does not allow half days'),
          AppErrorType.leaveHalfDay,
        ),
        'end half day': (
          _field('endHalfDay', 'a single-day request is a half day'),
          AppErrorType.leaveHalfDay,
        ),
      };

      cases.forEach((name, c) {
        test(
          'given [$name], when [mapCreateError], then maps ${c.$2.name}',
          () {
            expect(LeaveService.mapCreateError(c.$1), c.$2);
          },
        );
      });

      test(
        'given [unknown field], when [mapCreateError], then keeps the error',
        () {
          final error = _field('reason', 'too short');

          expect(LeaveService.mapCreateError(error), same(error));
        },
      );

      test(
        'given [other status], when [mapCreateError], then keeps the error',
        () {
          final error = _api(500);

          expect(LeaveService.mapCreateError(error), same(error));
        },
      );

      test(
        'given [non API error], when [mapCreateError], then keeps the error',
        () {
          expect(LeaveService.mapCreateError('boom'), 'boom');
        },
      );
    });

    group('mapCancelError', () {
      test('given [403], when [mapCancelError], then maps not cancellable', () {
        expect(
          LeaveService.mapCancelError(_api(403)),
          AppErrorType.leaveNotCancellable,
        );
      });

      test(
        'given [other error], when [mapCancelError], then keeps the error',
        () {
          final error = _api(500);

          expect(LeaveService.mapCancelError(error), same(error));
          expect(LeaveService.mapCancelError('boom'), 'boom');
        },
      );
    });
  });
}
