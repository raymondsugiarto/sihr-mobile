import 'package:flutter/widgets.dart';

/// Unwraps a typed `extra` payload (MO-ROUTE-005). A missing or wrong-typed
/// payload passes `null` so the screen can fall back to its defaults.
Widget buildScreen<T>({
  required Object? data,
  required Widget Function(T? data) builder,
}) {
  return builder(data is T ? data : null);
}
