import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_error_detail.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/clock_req.dart';
import 'package:hr_mobile/src/modules/attendance/service/attendance_service.dart';
import 'package:mockito/mockito.dart';

import '../../../../mock_response/mocks.mocks.dart';
import '../../../../mock_response/mock_position.dart';

void main() {
  late MockAttendanceRepository repository;
  late MockLocationService location;
  late MockSessionService session;
  late AttendanceService service;
  final event = AttendanceEventRes.fake();
  final reasonError = ApiErrorResponse(
    code: 'VALIDATION_ERROR',
    message: 'a reason is required: out_of_range',
    errors: [ApiErrorDetail(field: 'reason', message: 'is required')],
    statusCode: 422,
  );

  setUp(() {
    repository = MockAttendanceRepository();
    location = MockLocationService();
    session = MockSessionService();
    service = AttendanceService(repository, location, session);
    when(
      location.findCurrent(),
    ).thenAnswer((_) async => fakePosition(isMocked: true));
    when(session.findDeviceId()).thenAnswer((_) async => 'device-1');
  });

  group('AttendanceService', () {
    group('clockIn', () {
      test(
        'given [consent required], when failed [clockIn], then throws locationConsentRequired',
        () async {
          when(repository.clockIn(any)).thenThrow(
            ApiErrorResponse(
              code: 'LOCATION_CONSENT_REQUIRED',
              message: 'consent first',
              errors: [],
              statusCode: 403,
            ),
          );

          await expectLater(
            service.clockIn(),
            throwsA(const AppError(AppErrorType.locationConsentRequired)),
          );
        },
      );

      test(
        'given [consent required], when failed [clockOut], then throws locationConsentRequired',
        () async {
          when(repository.clockOut(any)).thenThrow(
            ApiErrorResponse(
              code: 'LOCATION_CONSENT_REQUIRED',
              message: 'consent first',
              errors: [],
              statusCode: 403,
            ),
          );

          await expectLater(
            service.clockOut(),
            throwsA(const AppError(AppErrorType.locationConsentRequired)),
          );
        },
      );

      test(
        'given [position], when success [clockIn], then sends the reading and returns the event',
        () async {
          when(repository.clockIn(any)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => event),
          );

          expect(await service.clockIn(reason: '  supplier visit  '), event);
          final sent =
              verify(repository.clockIn(captureAny)).captured.single
                  as ClockReq;
          expect(sent.latitude, -6.2088);
          expect(sent.accuracyMeters, 12);
          expect(sent.isMockLocation, isTrue);
          expect(sent.deviceId, 'device-1');
          expect(sent.reason, 'supplier visit');
          expect(sent.source, 'mobile');
        },
      );

      test(
        'given [out of range without reason], when failed [clockIn], then throws reasonRequired',
        () async {
          when(repository.clockIn(any)).thenThrow(reasonError);

          await expectLater(
            service.clockIn(),
            throwsA(const AppError(AppErrorType.reasonRequired)),
          );
          final sent =
              verify(repository.clockIn(captureAny)).captured.single
                  as ClockReq;
          expect(sent.reason, isNull);
        },
      );

      test(
        'given [reason still rejected], when failed [clockIn], then throws the backend error',
        () async {
          when(repository.clockIn(any)).thenThrow(reasonError);

          await expectLater(
            service.clockIn(reason: 'ok'),
            throwsA(AppError(reasonError)),
          );
        },
      );

      test(
        'given [other backend error], when failed [clockIn], then throws AppError',
        () async {
          final conflict = ApiErrorResponse(
            code: 'CONFLICT',
            message: 'already',
            errors: [],
            statusCode: 409,
          );
          when(repository.clockIn(any)).thenThrow(conflict);

          await expectLater(service.clockIn(), throwsA(AppError(conflict)));
        },
      );

      test(
        'given [location failure], when failed [clockIn], then throws AppError',
        () async {
          when(
            location.findCurrent(),
          ).thenThrow(const AppError(AppErrorType.locationPermissionDenied));

          await expectLater(
            service.clockIn(),
            throwsA(const AppError(AppErrorType.locationPermissionDenied)),
          );
          verifyNever(repository.clockIn(any));
        },
      );
    });

    group('clockOut', () {
      test(
        'given [position], when success [clockOut], then returns the event',
        () async {
          when(repository.clockOut(any)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => event),
          );

          expect(await service.clockOut(), event);
          verifyNever(repository.clockIn(any));
        },
      );

      test(
        'given [server error], when failed [clockOut], then throws AppError',
        () async {
          when(repository.clockOut(any)).thenThrow(Exception('500'));

          expect(service.clockOut, throwsA(isA<AppError>()));
        },
      );
    });

    group('findByFilter', () {
      final filter = AttendanceDayFilterReq.fake();

      test(
        'given [AttendanceDayFilterReq], when success [findByFilter], then unwraps data',
        () async {
          final page = PaginationResult.fake<AttendanceDayRes>(
            fakeContentGenerator: AttendanceDayRes.fake,
          );
          when(repository.findByFilter(filter)).thenAnswer(
            (_) async => ApiResponse.fake(fakeContentGenerator: () => page),
          );

          expect(await service.findByFilter(filter), page);
        },
      );

      test(
        'given [AttendanceDayFilterReq], when failed [findByFilter], then throws AppError',
        () async {
          when(repository.findByFilter(filter)).thenThrow(Exception('500'));

          expect(() => service.findByFilter(filter), throwsA(isA<AppError>()));
        },
      );
    });
  });
}
