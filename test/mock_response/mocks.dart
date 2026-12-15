import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hr_mobile/src/core/modules/consent/repository/consent_repository.dart';
import 'package:hr_mobile/src/core/modules/consent/repository/consent_repository_local.dart';
import 'package:hr_mobile/src/core/modules/consent/service/consent_service.dart';
import 'package:hr_mobile/src/core/modules/document/service/document_sharer.dart';
import 'package:hr_mobile/src/core/modules/location/repository/location_repository.dart';
import 'package:hr_mobile/src/core/modules/location/service/location_service.dart';
import 'package:hr_mobile/src/core/modules/push/repository/device_repository.dart';
import 'package:hr_mobile/src/core/modules/session/repository/session_repository.dart';
import 'package:hr_mobile/src/core/modules/session/repository/session_repository_local.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:hr_mobile/src/modules/attendance/repository/attendance_repository.dart';
import 'package:hr_mobile/src/modules/attendance/service/attendance_service.dart';
import 'package:hr_mobile/src/modules/attendance_correction/repository/attendance_correction_repository.dart';
import 'package:hr_mobile/src/modules/attendance_correction/service/attendance_correction_service.dart';
import 'package:hr_mobile/src/modules/leave/repository/leave_repository.dart';
import 'package:hr_mobile/src/modules/leave/service/leave_service.dart';
import 'package:hr_mobile/src/modules/leave_balance/repository/leave_balance_repository.dart';
import 'package:hr_mobile/src/modules/leave_balance/service/leave_balance_service.dart';
import 'package:hr_mobile/src/modules/leave_calendar/repository/leave_calendar_repository.dart';
import 'package:hr_mobile/src/modules/leave_calendar/service/leave_calendar_service.dart';
import 'package:hr_mobile/src/modules/leave_type/repository/leave_type_repository.dart';
import 'package:hr_mobile/src/modules/leave_type/service/leave_type_service.dart';
import 'package:hr_mobile/src/modules/notification/repository/notification_repository.dart';
import 'package:hr_mobile/src/modules/notification/service/notification_service.dart';
import 'package:hr_mobile/src/modules/overtime/repository/overtime_repository.dart';
import 'package:hr_mobile/src/modules/overtime/service/overtime_service.dart';
import 'package:hr_mobile/src/modules/overtime_rule/repository/overtime_rule_repository.dart';
import 'package:hr_mobile/src/modules/overtime_rule/service/overtime_rule_service.dart';
import 'package:hr_mobile/src/modules/overtime_summary/repository/overtime_summary_repository.dart';
import 'package:hr_mobile/src/modules/overtime_summary/service/overtime_summary_service.dart';
import 'package:hr_mobile/src/modules/payslip/repository/payslip_repository.dart';
import 'package:hr_mobile/src/modules/payslip/service/payslip_service.dart';
import 'package:hr_mobile/src/modules/profile/repository/profile_repository.dart';
import 'package:hr_mobile/src/modules/profile/service/profile_service.dart';
import 'package:hr_mobile/src/modules/roster/repository/roster_repository.dart';
import 'package:hr_mobile/src/modules/roster/service/roster_service.dart';
import 'package:mockito/annotations.dart';

/// mockito mocks shared by repository, service and BLoC tests (MO-TEST-007).
@GenerateMocks([
  Dio,
  FlutterSecureStorage,
  SessionRepository,
  SessionRepositoryLocal,
  SessionService,
  LocationRepository,
  LocationService,
  AttendanceRepository,
  AttendanceService,
  AttendanceCorrectionRepository,
  AttendanceCorrectionService,
  LeaveRepository,
  LeaveService,
  LeaveBalanceRepository,
  LeaveBalanceService,
  LeaveCalendarRepository,
  LeaveCalendarService,
  LeaveTypeRepository,
  LeaveTypeService,
  OvertimeRepository,
  OvertimeService,
  OvertimeRuleRepository,
  OvertimeRuleService,
  OvertimeSummaryRepository,
  OvertimeSummaryService,
  RosterRepository,
  RosterService,
  ProfileRepository,
  ProfileService,
  NotificationRepository,
  NotificationService,
  ConsentRepository,
  ConsentRepositoryLocal,
  ConsentService,
  DeviceRepository,
  PayslipRepository,
  PayslipService,
  DocumentSharer,
])
void main() {}
