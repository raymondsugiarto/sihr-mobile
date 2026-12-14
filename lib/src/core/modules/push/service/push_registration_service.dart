import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hr_mobile/src/core/modules/push/enum/device_platform.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_create_req.dart';
import 'package:hr_mobile/src/core/modules/push/model/device_unregister_req.dart';
import 'package:hr_mobile/src/core/modules/push/repository/device_repository.dart';
import 'package:hr_mobile/src/core/modules/push/service/push_token_source.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';
import 'package:injectable/injectable.dart';

/// Keeps the backend informed of this device's push token (PRD 3.7): registers
/// it after sign-in and on refresh, unregisters it on sign-out. Every failure
/// is swallowed; push is never allowed to break sign-in or sign-out.
@singleton
class PushRegistrationService {
  PushRegistrationService(
    this.repository,
    this.tokenSource,
    this.sessionService,
  );

  /// The API accepts tokens of 16-4096 characters.
  static const int minTokenLength = 16;
  static const int maxTokenLength = 4096;

  final DeviceRepository repository;
  final PushTokenSource tokenSource;
  final SessionService sessionService;

  /// Overrides `Platform.isIOS` (tests).
  @visibleForTesting
  bool? isIosOverride;

  bool _started = false;
  String? _registeredUserId;
  String? _registeredToken;
  StreamSubscription<String>? _refreshSubscription;

  DevicePlatform get platform => (isIosOverride ?? Platform.isIOS)
      ? DevicePlatform.ios
      : DevicePlatform.android;

  /// Starts following the session. Safe to call more than once.
  void start() {
    if (_started) {
      return;
    }
    _started = true;
    sessionService.addListener(_handleSession);
    sessionService.addSignOutHook(unregister);
    _handleSession();
  }

  void _handleSession() {
    final userId = sessionService.current?.user.id;
    if (userId == null) {
      _registeredUserId = null;
      return;
    }
    if (userId != _registeredUserId) {
      _registeredUserId = userId;
      unawaited(register());
    }
  }

  /// Sends the current token and follows later refreshes.
  Future<void> register() async {
    try {
      final token = await tokenSource.currentToken();
      if (_isValid(token)) {
        await _send(token!);
      }
      _refreshSubscription ??= tokenSource.onTokenRefresh.listen(
        _handleRefresh,
      );
    } catch (_) {
      _registeredUserId = null;
    }
  }

  /// Tells the backend to stop pushing to this device. Called before the
  /// session is revoked so the request is still authorized.
  Future<void> unregister() async {
    await _refreshSubscription?.cancel();
    _refreshSubscription = null;
    try {
      final token = _registeredToken ?? await tokenSource.currentToken();
      if (_isValid(token)) {
        await repository.unregister(DeviceUnregisterReq(token: token!));
      }
    } catch (_) {
      // The backend drops stale tokens on its own.
    } finally {
      _registeredToken = null;
      _registeredUserId = null;
    }
  }

  void _handleRefresh(String token) {
    if (sessionService.isSignedIn && _isValid(token)) {
      unawaited(_send(token).catchError((Object _) {}));
    }
  }

  Future<void> _send(String token) async {
    await repository.create(
      DeviceCreateReq(token: token, platform: platform.value),
    );
    _registeredToken = token;
  }

  bool _isValid(String? token) =>
      token != null &&
      token.length >= minTokenLength &&
      token.length <= maxTokenLength;
}
