import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_form_input.dart';
import 'package:hr_mobile/src/core/modules/session/widget/session_validators.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';

/// Asks for the reason the server requires for an out-of-range or
/// low-accuracy clock event. Resolves to the reason, or null when cancelled.
class ClockReasonDialog extends StatefulWidget {
  const ClockReasonDialog({super.key});

  static Future<String?> show(BuildContext context) => showDialog<String>(
    context: context,
    builder: (_) => const ClockReasonDialog(),
  );

  @override
  State<ClockReasonDialog> createState() => _ClockReasonDialogState();
}

class _ClockReasonDialogState extends State<ClockReasonDialog> {
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

  void handleSubmit() {
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) {
      return;
    }
    Navigator.of(context).pop((form.instantValue['reason'] as String).trim());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('attendance.clock.reason_title'.tr()),
      content: FormBuilder(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('attendance.clock.reason_message'.tr()),
            const SizedBox(height: AppSpacing.md),
            AppFormInput(
              name: 'reason',
              label: 'attendance.clock.reason_label'.tr(),
              maxLines: 3,
              validator: SessionValidators.reason(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('common.cancel'.tr()),
        ),
        FilledButton(
          onPressed: handleSubmit,
          child: Text('attendance.clock.reason_submit'.tr()),
        ),
      ],
    );
  }
}
