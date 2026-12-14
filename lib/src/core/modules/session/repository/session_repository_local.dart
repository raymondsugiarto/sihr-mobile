import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hr_mobile/src/core/modules/session/model/session_res.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Device-side session data.
///
/// Tokens live in the Keychain/Keystore (MO-STORE-011); the remembered company
/// code is not a secret and lives in shared preferences.
@singleton
class SessionRepositoryLocal {
  SessionRepositoryLocal(this.secureStorage, this.preferences);

  final FlutterSecureStorage secureStorage;
  final SharedPreferences preferences;

  static const String sessionKey = 'session';
  static const String deviceIdKey = 'device_id';
  static const String companyCodeKey = 'company_code';

  Future<SessionRes?> findByID() async {
    final raw = await secureStorage.read(key: sessionKey);
    if (raw == null) {
      return null;
    }
    try {
      return SessionRes.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on FormatException {
      await secureStorage.delete(key: sessionKey);
      return null;
    }
  }

  Future<void> update(SessionRes data) =>
      secureStorage.write(key: sessionKey, value: jsonEncode(data.toJson()));

  Future<void> delete() => secureStorage.delete(key: sessionKey);

  /// A random ID created once per install, sent for device binding.
  Future<String> findDeviceId() async {
    final existing = await secureStorage.read(key: deviceIdKey);
    if (existing != null && existing.isNotEmpty) {
      return existing;
    }
    final created = const Uuid().v4();
    await secureStorage.write(key: deviceIdKey, value: created);
    return created;
  }

  String? findCompanyCode() => preferences.getString(companyCodeKey);

  Future<void> updateCompanyCode(String code) =>
      preferences.setString(companyCodeKey, code);
}
