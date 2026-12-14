import 'package:material_ui/material_ui.dart';

/// Shows an error message (MO-ERR-003).
void showError(BuildContext context, String message) {
  final scheme = Theme.of(context).colorScheme;
  _show(context, message, scheme.errorContainer, scheme.onErrorContainer);
}

/// Shows a success message (MO-ERR-003).
void showSuccess(BuildContext context, String message) {
  final scheme = Theme.of(context).colorScheme;
  _show(context, message, scheme.primaryContainer, scheme.onPrimaryContainer);
}

void _show(
  BuildContext context,
  String message,
  Color background,
  Color foreground,
) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: background,
        content: Text(message, style: TextStyle(color: foreground)),
      ),
    );
}
