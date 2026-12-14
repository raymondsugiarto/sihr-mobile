import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/modules/location/service/location_service.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/api_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/attendance/enum/attendance_event_type.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_filter_req.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_day_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/attendance_event_res.dart';
import 'package:hr_mobile/src/modules/attendance/model/clock_req.dart';
import 'package:hr_mobile/src/modules/attendance/repository/attendance_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class AttendanceService {
  AttendanceService(this.repository, this.locationService, this.sessionService);

  final AttendanceRepository repository;
  final LocationService locationService;
  final SessionService sessionService;

  /// Backend code of a 403 when the tenant requires location consent first.
  static const String locationConsentRequiredCode = 'LOCATION_CONSENT_REQUIRED';

  Future<AttendanceEventRes> clockIn({String? reason}) =>
      _clock(AttendanceEventType.clockIn, reason);

  Future<AttendanceEventRes> clockOut({String? reason}) =>
      _clock(AttendanceEventType.clockOut, reason);

  Future<PaginationResult<AttendanceDayRes>> findByFilter(
    AttendanceDayFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  /// Reads the location and sends one clock event. When the server needs an
  /// approval reason (out of range, low accuracy, ...) it answers with a
  /// `reason` field error, which becomes [AppErrorType.reasonRequired] so the
  /// UI can ask for it and retry.
  Future<AttendanceEventRes> _clock(
    AttendanceEventType type,
    String? reason,
  ) async {
    try {
      final position = await locationService.findCurrent();
      final trimmed = reason?.trim();
      final data = ClockReq(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracyMeters: position.accuracy,
        deviceId: await sessionService.findDeviceId(),
        isMockLocation: position.isMocked,
        reason: trimmed == null || trimmed.isEmpty ? null : trimmed,
      );
      final ApiResponse<AttendanceEventRes> response =
          type == AttendanceEventType.clockIn
          ? await repository.clockIn(data)
          : await repository.clockOut(data);
      return response.data;
    } on ApiErrorResponse catch (error) {
      if (error.code == locationConsentRequiredCode) {
        throw const AppError(AppErrorType.locationConsentRequired);
      }
      if (error.hasField('reason') && (reason == null || reason.isEmpty)) {
        throw const AppError(AppErrorType.reasonRequired);
      }
      throw AppError(error);
    } catch (error) {
      throw AppError(error);
    }
  }
}
