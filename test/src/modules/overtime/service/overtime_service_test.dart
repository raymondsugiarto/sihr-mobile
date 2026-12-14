import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_error_detail.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/service/overtime_service.dart';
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
  late MockOvertimeRepository repository;
  late OvertimeService service;
  final filter = OvertimeRequestFilterReq.fake();
  final req = OvertimeRequestCreateReq.fake();
  final request = OvertimeRequestRes.fake();

  setUp(() {
    repository = MockOvertimeRepository();
    service = OvertimeService(repository);
  });

  group('OvertimeService', () {
    group('findByFilter', () {
      test(
        'given [filter], when success [findByFilter], then unwraps data',
        () async {
          final page = PaginationResult.fake<OvertimeRequestRes>(
            fakeContentGenerator: OvertimeRequestRes.fake,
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
        when(repository.findByID('o1')).thenAnswer(
          (_) async => ApiResponse.fake(fakeContentGenerator: () => request),
        );

        expect(await service.findByID('o1'), request);
      });

      test(
        'given [id], when failed [findByID], then throws AppError',
        () async {
          when(repository.findByID('o1')).thenThrow(Exception('404'));

          expect(() => service.findByID('o1'), throwsA(isA<AppError>()));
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
              message:
                  'overlaps with an existing overtime request on 2026-11-20',
            ),
          );

          await expectLater(
            service.create(req),
            throwsA(
              isA<AppError>().having(
                (e) => e.type,
                'type',
                AppErrorType.overtimeOverlap,
              ),
            ),
          );
        },
      );
    });

    group('cancel', () {
      test('given [id], when success [cancel], then completes', () async {
        when(repository.cancel('o1')).thenAnswer((_) async {});

        await service.cancel('o1');

        verify(repository.cancel('o1')).called(1);
      });

      test('given [id], when failed [cancel], then throws AppError', () async {
        when(repository.cancel('o1')).thenThrow(Exception('500'));

        expect(() => service.cancel('o1'), throwsA(isA<AppError>()));
      });

      test(
        'given [already reviewed], when failed [cancel], then throws the not cancellable message',
        () async {
          when(repository.cancel('o1')).thenThrow(_api(409));

          await expectLater(
            service.cancel('o1'),
            throwsA(
              isA<AppError>().having(
                (e) => e.type,
                'type',
                AppErrorType.overtimeNotCancellable,
              ),
            ),
          );
        },
      );
    });

    group('mapCreateError', () {
      // Messages are the ones written by backend/internal/module/overtime
      // (compute.go Check, request.go checkWindow / checkDay, service.go).
      final cases = <String, (Object, AppErrorType)>{
        '409 overlap': (
          _api(
            409,
            message:
                'overlaps with an existing overtime request on 2026-11-20 (18:00-20:00)',
          ),
          AppErrorType.overtimeOverlap,
        ),
        'below minimum': (
          _field('endTime', 'overtime must be at least 30 minutes'),
          AppErrorType.overtimeBelowMinimum,
        ),
        'rounds to zero': (
          _field('endTime', 'the duration rounds down to zero paid minutes'),
          AppErrorType.overtimeRoundsToZero,
        ),
        'claim not over': (
          _field(
            'endTime',
            'the claimed time is not over yet; claim it after it has happened',
          ),
          AppErrorType.overtimeNotOver,
        ),
        'request already over': (
          _field(
            'endTime',
            'the requested time is already over; claim it with source "claim"',
          ),
          AppErrorType.overtimeAlreadyOver,
        ),
        'daily cap': (
          _field(
            'workDate',
            'exceeds the daily limit of 4 hours (60 minutes already requested or approved that day)',
          ),
          AppErrorType.overtimeDailyLimit,
        ),
        'monthly cap': (
          _field(
            'workDate',
            'exceeds the monthly limit of 40 hours (0 minutes already requested or approved that month)',
          ),
          AppErrorType.overtimeMonthlyLimit,
        ),
        'approved leave': (
          _field(
            'workDate',
            'the employee has approved leave on 2026-11-20; overtime is not possible on a leave day',
          ),
          AppErrorType.overtimeOnLeave,
        ),
        'claim too old': (
          _field(
            'workDate',
            'a claim cannot be older than 2026-10-01 (30 days back)',
          ),
          AppErrorType.overtimeDateWindow,
        ),
        'claim in the future': (
          _field(
            'workDate',
            'overtime in the future cannot be claimed; submit a request instead',
          ),
          AppErrorType.overtimeDateWindow,
        ),
        'request in the past': (
          _field(
            'workDate',
            'a request must be for today or later; claim past overtime with source "claim"',
          ),
          AppErrorType.overtimeDateWindow,
        ),
        'request too far ahead': (
          _field(
            'workDate',
            'a request cannot be more than 14 days ahead (until 2026-12-01)',
          ),
          AppErrorType.overtimeDateWindow,
        ),
        'no published shift': (
          _field(
            'workDate',
            'there is no published shift for this date, so the claim cannot be checked against attendance; ask HR to publish the roster',
          ),
          AppErrorType.overtimeClaimNoSchedule,
        ),
        'no clock in/out': (
          _field(
            'workDate',
            'there is no approved clock-in and clock-out for this date; attendance must show the time worked',
          ),
          AppErrorType.overtimeClaimNoClock,
        ),
        'nothing worked': (
          _field(
            'workDate',
            'attendance shows no time worked beyond the scheduled shift end on this date',
          ),
          AppErrorType.overtimeClaimNothingWorked,
        ),
        'overlaps the shift': (
          _field(
            'startTime',
            'overtime must be outside the scheduled shift (09:00-17:00)',
          ),
          AppErrorType.overtimeOverlapsShift,
        ),
        'claim not backed by attendance': (
          _field(
            'startTime',
            'the claimed time must lie within the time attendance shows was worked beyond the shift (17:00-19:00)',
          ),
          AppErrorType.overtimeClaimNotVerified,
        ),
      };

      cases.forEach((name, entry) {
        test(
          'given [$name], when [mapCreateError], then maps ${entry.$2.name}',
          () {
            expect(OvertimeService.mapCreateError(entry.$1), entry.$2);
          },
        );
      });

      test('given [non-api error], when [mapCreateError], then unchanged', () {
        final error = Exception('x');

        expect(OvertimeService.mapCreateError(error), same(error));
      });

      test(
        'given [409 of another kind], when [mapCreateError], then unchanged',
        () {
          final error = _api(409, message: 'something else');

          expect(OvertimeService.mapCreateError(error), same(error));
        },
      );

      test('given [status 500], when [mapCreateError], then unchanged', () {
        final error = _api(500);

        expect(OvertimeService.mapCreateError(error), same(error));
      });

      test(
        'given [unknown field or message], when [mapCreateError], then unchanged',
        () {
          final unknownField = _field(
            'reason',
            'must be at least 3 characters',
          );
          final unknownMessage = _field(
            'endTime',
            'must differ from startTime',
          );
          final noDetails = _api(422);

          expect(
            OvertimeService.mapCreateError(unknownField),
            same(unknownField),
          );
          expect(
            OvertimeService.mapCreateError(unknownMessage),
            same(unknownMessage),
          );
          expect(OvertimeService.mapCreateError(noDetails), same(noDetails));
        },
      );

      test(
        'given [first detail unknown], when [mapCreateError], then maps a later one',
        () {
          final error = _api(
            422,
            errors: [
              ApiErrorDetail(field: 'reason', message: 'short'),
              ApiErrorDetail(
                field: 'endTime',
                message: 'overtime must be at least 30 minutes',
              ),
            ],
          );

          expect(
            OvertimeService.mapCreateError(error),
            AppErrorType.overtimeBelowMinimum,
          );
        },
      );
    });

    group('mapCancelError', () {
      test(
        'given [403 or 409], when [mapCancelError], then not cancellable',
        () {
          expect(
            OvertimeService.mapCancelError(_api(403)),
            AppErrorType.overtimeNotCancellable,
          );
          expect(
            OvertimeService.mapCancelError(_api(409)),
            AppErrorType.overtimeNotCancellable,
          );
        },
      );

      test('given [other error], when [mapCancelError], then unchanged', () {
        final api = _api(500);
        final other = Exception('x');

        expect(OvertimeService.mapCancelError(api), same(api));
        expect(OvertimeService.mapCancelError(other), same(other));
      });
    });
  });
}
