import 'package:file_picker/file_picker.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';

/// The only place that touches the `file_picker` plugin: picks a PDF / JPEG /
/// PNG for a request and saves a downloaded attachment to the device.
abstract final class LeaveFilePicker {
  /// The chosen file, or null when cancelled or unreadable.
  static Future<LeaveAttachmentDto?> pick() async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: LeaveAttachmentDto.allowedExtensions,
    );
    if (file == null) {
      return null;
    }
    try {
      return LeaveAttachmentDto(
        name: file.name,
        bytes: await file.readAsBytes(),
      );
    } on Exception {
      return null;
    }
  }

  /// True once the user chose a destination and the file was written.
  static Future<bool> save(LeaveAttachmentDto attachment) async {
    final uri = await FilePicker.saveFile(
      fileName: attachment.name,
      bytes: attachment.bytes,
      mimeType: _mimeType(attachment.name),
    );
    return uri != null;
  }

  static String _mimeType(String name) {
    final lower = name.toLowerCase();
    if (lower.endsWith('.pdf')) {
      return 'application/pdf';
    }
    if (lower.endsWith('.png')) {
      return 'image/png';
    }
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) {
      return 'image/jpeg';
    }
    return 'application/octet-stream';
  }
}
