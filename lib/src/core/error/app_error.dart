import 'package:hr_mobile/src/core/error/app_error_type.dart';
import 'package:hr_mobile/src/core/translate/translator.dart';
import 'package:hr_mobile/src/entity/api_error_response.dart';

/// The only error type that reaches a BLoC or widget (MO-ERR-001).
///
/// Wraps an [AppErrorType], an [ApiErrorResponse], a message string, another
/// [AppError] or any other thrown object.
class AppError implements Exception {
  const AppError(this.error);

  final Object? error;

  /// The innermost wrapped object.
  Object? get root {
    final inner = error;
    return inner is AppError ? inner.root : inner;
  }

  AppErrorType? get type {
    final value = root;
    return value is AppErrorType ? value : null;
  }

  ApiErrorResponse? get response {
    final value = root;
    return value is ApiErrorResponse ? value : null;
  }

  /// HTTP status of a backend error, if any.
  int? get statusCode => response?.statusCode;

  /// Translated, user-facing message.
  String get message {
    final value = root;
    if (value is AppErrorType) {
      return translateKey(value.message);
    }
    if (value is ApiErrorResponse) {
      return translateResponse(value);
    }
    if (value is String && value.isNotEmpty) {
      return value;
    }
    return translateKey(AppErrorType.unknown.message);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is AppError && other.root == root);

  @override
  int get hashCode => root.hashCode;

  @override
  String toString() => 'AppError($root)';
}
