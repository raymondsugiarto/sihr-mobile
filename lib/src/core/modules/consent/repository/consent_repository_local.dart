import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Device-side cache of accepted consents, so `GET /consents/me` is not called
/// on every launch. Keyed per user so a second account on the device is asked.
@singleton
class ConsentRepositoryLocal {
  ConsentRepositoryLocal(this.preferences);

  final SharedPreferences preferences;

  static const String locationKeyPrefix = 'consent_location_';

  /// The accepted location policy version of [userId], if any.
  String? findLocation(String userId) =>
      preferences.getString('$locationKeyPrefix$userId');

  Future<void> updateLocation(String userId, String policyVersion) =>
      preferences.setString('$locationKeyPrefix$userId', policyVersion);
}
