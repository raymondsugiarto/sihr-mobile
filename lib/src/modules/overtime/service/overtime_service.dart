import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_create_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_filter_req.dart';
import 'package:hr_mobile/src/modules/overtime/model/overtime_request_res.dart';
import 'package:hr_mobile/src/modules/overtime/repository/overtime_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class OvertimeService {
  OvertimeService(this.repository);

  final OvertimeRepository repository;

  Future<PaginationResult<OvertimeRequestRes>> findByFilter(
    OvertimeRequestFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<OvertimeRequestRes> findByID(String id) async {
    try {
      return (await repository.findByID(id)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<OvertimeRequestRes> create(OvertimeRequestCreateReq data) async {
    try {
      return (await repository.create(data)).data;
    } catch (error) {
      throw AppError(mapCreateError(error));
    }
  }

  Future<void> cancel(String id) async {
    try {
      await repository.cancel(id);
    } catch (error) {
      throw AppError(mapCancelError(error));
    }
  }

  /// Maps the backend's 422 field errors and 409 conflicts of
  /// `POST /overtime-requests` to specific, translatable messages. The backend
  /// answers every rule with `VALIDATION_ERROR` (field in `errors[]`) or
  /// `CONFLICT`, so the field plus a keyword of the (English) message decide.
  /// Unknown cases fall through unchanged to the generic `errors.*` lookup.
  static Object mapCreateError(Object error) {
    if (error is! ApiErrorResponse) {
      return error;
    }
    if (error.statusCode == 409) {
      return _has(error.message, 'overlap')
          ? AppErrorType.overtimeOverlap
          : error;
    }
    if (error.statusCode != 422) {
      return error;
    }
    for (final detail in error.errors) {
      final mapped = _mapField(detail.field, detail.message);
      if (mapped != null) {
        return mapped;
      }
    }
    return error;
  }

  /// `POST /overtime-requests/:id/cancel`: 403 / 409 mean the request is no
  /// longer pending (reviewed meanwhile).
  static Object mapCancelError(Object error) {
    if (error is ApiErrorResponse &&
        (error.statusCode == 409 || error.statusCode == 403)) {
      return AppErrorType.overtimeNotCancellable;
    }
    return error;
  }

  static AppErrorType? _mapField(String? field, String message) {
    switch (field) {
      case 'endTime':
        return _first(message, {
          'at least': AppErrorType.overtimeBelowMinimum,
          'zero paid': AppErrorType.overtimeRoundsToZero,
          'not over yet': AppErrorType.overtimeNotOver,
          'already over': AppErrorType.overtimeAlreadyOver,
        });
      case 'workDate':
        return _first(message, {
          'daily limit': AppErrorType.overtimeDailyLimit,
          'monthly limit': AppErrorType.overtimeMonthlyLimit,
          'approved leave': AppErrorType.overtimeOnLeave,
          'no published shift': AppErrorType.overtimeClaimNoSchedule,
          'no approved clock-in': AppErrorType.overtimeClaimNoClock,
          'no time worked': AppErrorType.overtimeClaimNothingWorked,
          'older than': AppErrorType.overtimeDateWindow,
          'days ahead': AppErrorType.overtimeDateWindow,
          'today or later': AppErrorType.overtimeDateWindow,
          'in the future': AppErrorType.overtimeDateWindow,
        });
      case 'startTime':
        return _first(message, {
          'scheduled shift': AppErrorType.overtimeOverlapsShift,
          'time attendance': AppErrorType.overtimeClaimNotVerified,
        });
      default:
        return null;
    }
  }

  static AppErrorType? _first(
    String message,
    Map<String, AppErrorType> keywords,
  ) {
    final text = message.toLowerCase();
    for (final entry in keywords.entries) {
      if (text.contains(entry.key)) {
        return entry.value;
      }
    }
    return null;
  }

  static bool _has(String text, String keyword) =>
      text.toLowerCase().contains(keyword);
}
