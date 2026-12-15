// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hr_mobile/src/config/api/auth_interceptor.dart' as _i1072;
import 'package:hr_mobile/src/config/api/dio_module.dart' as _i432;
import 'package:hr_mobile/src/config/local/shared_preference_config.dart'
    as _i770;
import 'package:hr_mobile/src/core/modules/consent/bloc/consent_bloc.dart'
    as _i701;
import 'package:hr_mobile/src/core/modules/consent/repository/consent_repository.dart'
    as _i702;
import 'package:hr_mobile/src/core/modules/consent/repository/consent_repository_local.dart'
    as _i703;
import 'package:hr_mobile/src/core/modules/consent/service/consent_service.dart'
    as _i704;
import 'package:hr_mobile/src/core/modules/document/service/document_sharer.dart'
    as _i9101;
import 'package:hr_mobile/src/core/modules/document/service/platform_document_sharer.dart'
    as _i9102;
import 'package:hr_mobile/src/core/modules/location/repository/location_repository.dart'
    as _i15;
import 'package:hr_mobile/src/core/modules/location/service/location_service.dart'
    as _i905;
import 'package:hr_mobile/src/core/modules/push/repository/device_repository.dart'
    as _i705;
import 'package:hr_mobile/src/core/modules/push/service/noop_push_token_source.dart'
    as _i706;
import 'package:hr_mobile/src/core/modules/push/service/push_registration_service.dart'
    as _i707;
import 'package:hr_mobile/src/core/modules/push/service/push_token_source.dart'
    as _i708;
import 'package:hr_mobile/src/core/modules/session/bloc/session_bloc.dart'
    as _i537;
import 'package:hr_mobile/src/core/modules/session/repository/session_repository.dart'
    as _i1072;
import 'package:hr_mobile/src/core/modules/session/repository/session_repository_local.dart'
    as _i569;
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart'
    as _i326;
import 'package:hr_mobile/src/modules/attendance/bloc/attendance_bloc.dart'
    as _i1061;
import 'package:hr_mobile/src/modules/attendance/repository/attendance_repository.dart'
    as _i639;
import 'package:hr_mobile/src/modules/attendance/service/attendance_service.dart'
    as _i582;
import 'package:hr_mobile/src/modules/attendance_correction/bloc/attendance_correction_bloc.dart'
    as _i107;
import 'package:hr_mobile/src/modules/attendance_correction/repository/attendance_correction_repository.dart'
    as _i849;
import 'package:hr_mobile/src/modules/attendance_correction/service/attendance_correction_service.dart'
    as _i865;
import 'package:hr_mobile/src/modules/leave/bloc/leave_bloc.dart' as _i514;
import 'package:hr_mobile/src/modules/leave/repository/leave_repository.dart'
    as _i692;
import 'package:hr_mobile/src/modules/leave/service/leave_service.dart'
    as _i856;
import 'package:hr_mobile/src/modules/leave_balance/bloc/leave_balance_bloc.dart'
    as _i1058;
import 'package:hr_mobile/src/modules/leave_balance/repository/leave_balance_repository.dart'
    as _i578;
import 'package:hr_mobile/src/modules/leave_balance/service/leave_balance_service.dart'
    as _i287;
import 'package:hr_mobile/src/modules/leave_calendar/bloc/leave_calendar_bloc.dart'
    as _i847;
import 'package:hr_mobile/src/modules/leave_calendar/repository/leave_calendar_repository.dart'
    as _i1064;
import 'package:hr_mobile/src/modules/leave_calendar/service/leave_calendar_service.dart'
    as _i896;
import 'package:hr_mobile/src/modules/leave_type/bloc/leave_type_bloc.dart'
    as _i715;
import 'package:hr_mobile/src/modules/leave_type/repository/leave_type_repository.dart'
    as _i944;
import 'package:hr_mobile/src/modules/leave_type/service/leave_type_service.dart'
    as _i282;
import 'package:hr_mobile/src/modules/notification/bloc/notification_bloc.dart'
    as _i709;
import 'package:hr_mobile/src/modules/notification/repository/notification_repository.dart'
    as _i710;
import 'package:hr_mobile/src/modules/notification/service/notification_service.dart'
    as _i711;
import 'package:hr_mobile/src/modules/overtime/bloc/overtime_bloc.dart'
    as _i786;
import 'package:hr_mobile/src/modules/overtime/repository/overtime_repository.dart'
    as _i97;
import 'package:hr_mobile/src/modules/overtime/service/overtime_service.dart'
    as _i1037;
import 'package:hr_mobile/src/modules/overtime_rule/bloc/overtime_rule_bloc.dart'
    as _i521;
import 'package:hr_mobile/src/modules/overtime_rule/repository/overtime_rule_repository.dart'
    as _i362;
import 'package:hr_mobile/src/modules/overtime_rule/service/overtime_rule_service.dart'
    as _i248;
import 'package:hr_mobile/src/modules/overtime_summary/bloc/overtime_summary_bloc.dart'
    as _i395;
import 'package:hr_mobile/src/modules/overtime_summary/repository/overtime_summary_repository.dart'
    as _i821;
import 'package:hr_mobile/src/modules/overtime_summary/service/overtime_summary_service.dart'
    as _i335;
import 'package:hr_mobile/src/modules/payslip/bloc/payslip_bloc.dart' as _i9103;
import 'package:hr_mobile/src/modules/payslip/repository/payslip_repository.dart'
    as _i9104;
import 'package:hr_mobile/src/modules/payslip/service/payslip_service.dart'
    as _i9105;
import 'package:hr_mobile/src/modules/profile/bloc/profile_bloc.dart' as _i184;
import 'package:hr_mobile/src/modules/profile/repository/profile_repository.dart'
    as _i1043;
import 'package:hr_mobile/src/modules/profile/service/profile_service.dart'
    as _i948;
import 'package:hr_mobile/src/modules/roster/bloc/roster_bloc.dart' as _i282;
import 'package:hr_mobile/src/modules/roster/repository/roster_repository.dart'
    as _i962;
import 'package:hr_mobile/src/modules/roster/service/roster_service.dart'
    as _i714;
import 'package:hr_mobile/src/router/app_router.dart' as _i1050;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final sharedPreferenceConfig = _$SharedPreferenceConfig();
    final dioModule = _$DioModule();
    gh.singleton<_i15.LocationRepository>(() => _i15.LocationRepository());
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => sharedPreferenceConfig.sharedPreferences,
      preResolve: true,
    );
    gh.singleton<_i558.FlutterSecureStorage>(
      () => sharedPreferenceConfig.secureStorage,
    );
    gh.singleton<_i361.Dio>(
      () => dioModule.hrPublicDio(),
      instanceName: 'hrPublic',
    );
    gh.singleton<_i703.ConsentRepositoryLocal>(
      () => _i703.ConsentRepositoryLocal(gh<_i460.SharedPreferences>()),
    );
    gh.singleton<_i708.PushTokenSource>(() => _i706.NoopPushTokenSource());
    gh.singleton<_i905.LocationService>(
      () => _i905.LocationService(gh<_i15.LocationRepository>()),
    );
    gh.singleton<_i569.SessionRepositoryLocal>(
      () => _i569.SessionRepositoryLocal(
        gh<_i558.FlutterSecureStorage>(),
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.singleton<_i1072.SessionRepository>(
      () => _i1072.SessionRepository(gh<_i361.Dio>(instanceName: 'hrPublic')),
    );
    gh.singleton<_i326.SessionService>(
      () => _i326.SessionService(
        gh<_i1072.SessionRepository>(),
        gh<_i569.SessionRepositoryLocal>(),
      ),
    );
    gh.singleton<_i1050.AppRouter>(
      () => _i1050.AppRouter(gh<_i326.SessionService>()),
    );
    gh.factory<_i537.SessionBloc>(
      () => _i537.SessionBloc(gh<_i326.SessionService>()),
    );
    gh.singleton<_i1072.AuthInterceptor>(
      () => _i1072.AuthInterceptor(
        gh<_i326.SessionService>(),
        gh<_i361.Dio>(instanceName: 'hrPublic'),
      ),
    );
    gh.singleton<_i361.Dio>(
      () => dioModule.hrDio(gh<_i1072.AuthInterceptor>()),
      instanceName: 'hr',
    );
    gh.singleton<_i702.ConsentRepository>(
      () => _i702.ConsentRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i705.DeviceRepository>(
      () => _i705.DeviceRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i9101.DocumentSharer>(() => _i9102.PlatformDocumentSharer());
    gh.singleton<_i9104.PayslipRepository>(
      () => _i9104.PayslipRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i710.NotificationRepository>(
      () => _i710.NotificationRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i639.AttendanceRepository>(
      () => _i639.AttendanceRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i962.RosterRepository>(
      () => _i962.RosterRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i1064.LeaveCalendarRepository>(
      () => _i1064.LeaveCalendarRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i578.LeaveBalanceRepository>(
      () => _i578.LeaveBalanceRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i1043.ProfileRepository>(
      () => _i1043.ProfileRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i944.LeaveTypeRepository>(
      () => _i944.LeaveTypeRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i849.AttendanceCorrectionRepository>(
      () => _i849.AttendanceCorrectionRepository(
        gh<_i361.Dio>(instanceName: 'hr'),
      ),
    );
    gh.singleton<_i692.LeaveRepository>(
      () => _i692.LeaveRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i362.OvertimeRuleRepository>(
      () => _i362.OvertimeRuleRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i821.OvertimeSummaryRepository>(
      () => _i821.OvertimeSummaryRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i97.OvertimeRepository>(
      () => _i97.OvertimeRepository(gh<_i361.Dio>(instanceName: 'hr')),
    );
    gh.singleton<_i704.ConsentService>(
      () => _i704.ConsentService(
        gh<_i702.ConsentRepository>(),
        gh<_i703.ConsentRepositoryLocal>(),
        gh<_i326.SessionService>(),
      ),
    );
    gh.singleton<_i9105.PayslipService>(
      () => _i9105.PayslipService(
        gh<_i9104.PayslipRepository>(),
        gh<_i9101.DocumentSharer>(),
      ),
    );
    gh.singleton<_i711.NotificationService>(
      () => _i711.NotificationService(gh<_i710.NotificationRepository>()),
    );
    gh.singleton<_i707.PushRegistrationService>(
      () => _i707.PushRegistrationService(
        gh<_i705.DeviceRepository>(),
        gh<_i708.PushTokenSource>(),
        gh<_i326.SessionService>(),
      ),
    );
    gh.factory<_i701.ConsentBloc>(
      () => _i701.ConsentBloc(gh<_i704.ConsentService>()),
    );
    gh.factory<_i9103.PayslipBloc>(
      () => _i9103.PayslipBloc(gh<_i9105.PayslipService>()),
    );
    gh.factory<_i709.NotificationBloc>(
      () => _i709.NotificationBloc(gh<_i711.NotificationService>()),
    );
    gh.singleton<_i582.AttendanceService>(
      () => _i582.AttendanceService(
        gh<_i639.AttendanceRepository>(),
        gh<_i905.LocationService>(),
        gh<_i326.SessionService>(),
      ),
    );
    gh.singleton<_i282.LeaveTypeService>(
      () => _i282.LeaveTypeService(gh<_i944.LeaveTypeRepository>()),
    );
    gh.singleton<_i287.LeaveBalanceService>(
      () => _i287.LeaveBalanceService(gh<_i578.LeaveBalanceRepository>()),
    );
    gh.factory<_i715.LeaveTypeBloc>(
      () => _i715.LeaveTypeBloc(gh<_i282.LeaveTypeService>()),
    );
    gh.singleton<_i248.OvertimeRuleService>(
      () => _i248.OvertimeRuleService(gh<_i362.OvertimeRuleRepository>()),
    );
    gh.factory<_i1058.LeaveBalanceBloc>(
      () => _i1058.LeaveBalanceBloc(gh<_i287.LeaveBalanceService>()),
    );
    gh.singleton<_i948.ProfileService>(
      () => _i948.ProfileService(gh<_i1043.ProfileRepository>()),
    );
    gh.singleton<_i865.AttendanceCorrectionService>(
      () => _i865.AttendanceCorrectionService(
        gh<_i849.AttendanceCorrectionRepository>(),
      ),
    );
    gh.singleton<_i714.RosterService>(
      () => _i714.RosterService(gh<_i962.RosterRepository>()),
    );
    gh.singleton<_i335.OvertimeSummaryService>(
      () => _i335.OvertimeSummaryService(gh<_i821.OvertimeSummaryRepository>()),
    );
    gh.factory<_i1061.AttendanceBloc>(
      () => _i1061.AttendanceBloc(gh<_i582.AttendanceService>()),
    );
    gh.factory<_i107.AttendanceCorrectionBloc>(
      () => _i107.AttendanceCorrectionBloc(
        gh<_i865.AttendanceCorrectionService>(),
      ),
    );
    gh.factory<_i184.ProfileBloc>(
      () => _i184.ProfileBloc(gh<_i948.ProfileService>()),
    );
    gh.singleton<_i1037.OvertimeService>(
      () => _i1037.OvertimeService(gh<_i97.OvertimeRepository>()),
    );
    gh.singleton<_i896.LeaveCalendarService>(
      () => _i896.LeaveCalendarService(gh<_i1064.LeaveCalendarRepository>()),
    );
    gh.factory<_i521.OvertimeRuleBloc>(
      () => _i521.OvertimeRuleBloc(gh<_i248.OvertimeRuleService>()),
    );
    gh.singleton<_i856.LeaveService>(
      () => _i856.LeaveService(gh<_i692.LeaveRepository>()),
    );
    gh.factory<_i282.RosterBloc>(
      () => _i282.RosterBloc(gh<_i714.RosterService>()),
    );
    gh.factory<_i514.LeaveBloc>(
      () => _i514.LeaveBloc(gh<_i856.LeaveService>()),
    );
    gh.factory<_i395.OvertimeSummaryBloc>(
      () => _i395.OvertimeSummaryBloc(gh<_i335.OvertimeSummaryService>()),
    );
    gh.factory<_i847.LeaveCalendarBloc>(
      () => _i847.LeaveCalendarBloc(gh<_i896.LeaveCalendarService>()),
    );
    gh.factory<_i786.OvertimeBloc>(
      () => _i786.OvertimeBloc(gh<_i1037.OvertimeService>()),
    );
    return this;
  }
}

class _$SharedPreferenceConfig extends _i770.SharedPreferenceConfig {}

class _$DioModule extends _i432.DioModule {}
