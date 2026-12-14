import 'dart:typed_data';

import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';
import 'package:hr_mobile/src/entity/pagination_result.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_create_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_filter_req.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_request_res.dart';
import 'package:hr_mobile/src/modules/leave/repository/leave_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class LeaveService {
  LeaveService(this.repository);

  final LeaveRepository repository;

  Future<PaginationResult<LeaveRequestRes>> findByFilter(
    LeaveRequestFilterReq params,
  ) async {
    try {
      return (await repository.findByFilter(params)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<LeaveRequestRes> findByID(String id) async {
    try {
      return (await repository.findByID(id)).data;
    } catch (error) {
      throw AppError(error);
    }
  }

  Future<LeaveRequestRes> create(LeaveRequestCreateReq data) async {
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

  Future<Uint8List> downloadAttachment(String id) async {
    try {
      return await repository.downloadAttachment(id);
    } catch (error) {
      throw AppError(error);
    }
  }

  /// Maps the backend's 422 field errors and 409 conflicts of
  /// `POST /leave-requests` to specific, translatable messages. The backend
  /// reuses `VALIDATION_ERROR` / `CONFLICT` for all of them, so the field name
  /// (and, where a field has several rules, a keyword of the message) decides.
  /// Unknown cases fall through unchanged to the generic `errors.*` lookup.
  static Object mapCreateError(Object error) {
    if (error is! ApiErrorResponse) {
      return error;
    }
    if (error.statusCode == 409) {
      return _has(error.message, 'overlap')
          ? AppErrorType.leaveOverlap
          : AppErrorType.leaveBalanceChanged;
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

  /// `POST /leave-requests/:id/cancel`: 403 / 409 mean the request is no
  /// longer pending (reviewed meanwhile).
  static Object mapCancelError(Object error) {
    if (error is ApiErrorResponse &&
        (error.statusCode == 409 || error.statusCode == 403)) {
      return AppErrorType.leaveNotCancellable;
    }
    return error;
  }

  static AppErrorType? _mapField(String? field, String message) {
    switch (field) {
      case 'days':
        return AppErrorType.leaveInsufficientBalance;
      case 'leaveTypeId':
        return _has(message, 'balance')
            ? AppErrorType.leaveNoBalance
            : AppErrorType.leaveTypeUnavailable;
      case 'file':
        return _has(message, 'required')
            ? AppErrorType.leaveAttachmentRequired
            : AppErrorType.leaveAttachmentInvalid;
      case 'startDate':
        return _has(message, 'working days')
            ? AppErrorType.leaveNoWorkingDays
            : AppErrorType.leaveStartTooEarly;
      case 'endDate':
        return AppErrorType.leaveDateRange;
      case 'startHalfDay':
      case 'endHalfDay':
        return AppErrorType.leaveHalfDay;
      default:
        return null;
    }
  }

  static bool _has(String text, String keyword) =>
      text.toLowerCase().contains(keyword);
}
