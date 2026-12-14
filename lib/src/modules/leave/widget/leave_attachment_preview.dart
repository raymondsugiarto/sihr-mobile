import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';

/// Shows a downloaded image attachment with a save action.
class LeaveAttachmentPreview extends StatelessWidget {
  const LeaveAttachmentPreview({
    super.key,
    required this.attachment,
    required this.onSave,
  });

  final LeaveAttachmentDto attachment;
  final VoidCallback onSave;

  static Future<void> show(
    BuildContext context, {
    required LeaveAttachmentDto attachment,
    required VoidCallback onSave,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) =>
          LeaveAttachmentPreview(attachment: attachment, onSave: onSave),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(attachment.name),
      content: SingleChildScrollView(
        child: Image.memory(
          attachment.bytes,
          errorBuilder: (_, _, _) => Text('leave.detail.preview_failed'.tr()),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('leave.detail.close'.tr()),
        ),
        FilledButton(
          onPressed: () {
            Navigator.of(context).pop();
            onSave();
          },
          child: Text('leave.detail.save'.tr()),
        ),
      ],
    );
  }
}
