import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:hr_mobile/src/core/error/app_error.dart';
import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/modules/session/model/password_forgot_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_create_req.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:hr_mobile/src/core/modules/session/model/token_refresh_req.dart';
import 'package:hr_mobile/src/core/modules/session/repository/session_repository.dart';
import 'package:hr_mobile/src/core/modules/session/repository/session_repository_local.dart';
import 'package:injectable/injectable.dart';

/// Owns the signed-in session: sign in/out, token refresh and route access.
///
/// Notifies listeners whenever the session starts or ends, so the router can
/// redirect.
@singleton
class SessionService extends ChangeNotifier {
  SessionService(this.repository, this.repositoryLocal);

  final SessionRepository repository;
  final SessionRepositoryLocal repositoryLocal;

  /// Feature permissions granted to any user linked to an employee record.
  static const List<String> employeePermissions = [
    'hr.attendance',
    'hr.attendance_correction',
    'hr.roster',
    'hr.leave',
    'hr.overtime',
    'hr.profile',
    'hr.notification',
    'hr.payslip',
    'hr.consent',
  ];

  SessionRes? _current;
  Future<String>? _refreshing;
  final List<Future<void> Function()> _signOutHooks = [];

  SessionRes? get current => _current;

  bool get isSignedIn => _current != null;

  String? get accessToken => _current?.accessToken;

  /// Restores the stored session at startup.
  Future<void> load() async {
    _current = await repositoryLocal.findByID();
  }

  Future<SessionRes> create(SessionCreateReq data) async {
    try {
      data.deviceId = await repositoryLocal.findDeviceId();
      final session = (await repository.create(data)).data;
      if (session.user.employeeId == null) {
        await _revoke(session.refreshToken);
        throw AppErrorType.notAnEmployee;
      }
      await repositoryLocal.update(session);
      await repositoryLocal.updateCompanyCode(session.tenant.code);
      _current = session;
      notifyListeners();
      return session;
    } catch (error) {
      throw AppError(error);
    }
  }

  /// Rotates the tokens once, even when several requests ask at the same time.
  /// A failed refresh ends the session.
  Future<String> refresh() {
    return _refreshing ??= _refresh().whenComplete(() => _refreshing = null);
  }

  Future<String> _refresh() async {
    final session = _current;
    if (session == null) {
      throw const AppError(AppErrorType.sessionExpired);
    }
    try {
      final token = (await repository.refresh(
        TokenRefreshReq(refreshToken: session.refreshToken),
      )).data;
      session
        ..accessToken = token.accessToken
        ..refreshToken = token.refreshToken
        ..expiresAt = token.expiresAt;
      await repositoryLocal.update(session);
      return token.accessToken;
    } catch (_) {
      await expire();
      throw const AppError(AppErrorType.sessionExpired);
    }
  }

  /// Registers [hook] to run, still authorized, before an explicit sign-out
  /// (for example to unregister the push token). A failing hook is ignored.
  void addSignOutHook(Future<void> Function() hook) => _signOutHooks.add(hook);

  /// Signs out on the server (best effort) and clears the device session.
  Future<void> delete() async {
    for (final hook in _signOutHooks) {
      try {
        await hook();
      } catch (_) {
        // Sign-out must not depend on side tasks.
      }
    }
    final session = _current;
    if (session != null) {
      await _revoke(session.refreshToken);
    }
    await expire();
  }

  /// Clears the device session without calling the server.
  Future<void> expire() async {
    await repositoryLocal.delete();
    _current = null;
    notifyListeners();
  }

  Future<void> forgotPassword(PasswordForgotReq data) async {
    try {
      await repository.forgotPassword(data);
    } catch (error) {
      throw AppError(error);
    }
  }

  String? findCompanyCode() => repositoryLocal.findCompanyCode();

  Future<String> findDeviceId() => repositoryLocal.findDeviceId();

  /// Route access check used by the router redirect only (MO-ROUTE-004).
  /// The API enforces the real permission (MO-SEC-003).
  bool isAuthorizedForPermission(String? permission) {
    if (permission == null) {
      return true;
    }
    final session = _current;
    if (session == null || session.user.employeeId == null) {
      return false;
    }
    final feature = permission.replaceFirst(RegExp(r'\.\*$'), '');
    return employeePermissions.contains(feature);
  }

  Future<void> _revoke(String refreshToken) async {
    try {
      await repository.delete(TokenRefreshReq(refreshToken: refreshToken));
    } catch (_) {
      // The device session is cleared regardless; the token expires on its own.
    }
  }
}
