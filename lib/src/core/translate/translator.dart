import 'package:easy_localization/easy_localization.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';

/// Translates a backend error through `errors.<code>` (MO-I18N-004).
///
/// Falls back to the backend's human-readable message, then to `errors.default`.
/// A raw code is never shown (MO-I18N-003).
String translateResponse(ApiErrorResponse response) {
  final key = 'errors.${response.code.toLowerCase()}';
  final translated = translateKey(key);
  if (translated != key) {
    return translated;
  }
  if (response.message.isNotEmpty) {
    return response.message;
  }
  return translateKey('errors.default');
}

/// Resolves [key], returning the key itself when no translation is loaded.
String translateKey(String key) {
  try {
    return key.tr();
  } catch (_) {
    return key;
  }
}
