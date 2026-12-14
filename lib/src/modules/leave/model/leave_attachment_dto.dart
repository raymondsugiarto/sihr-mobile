import 'dart:typed_data';

/// An attachment picked on the device or downloaded from a request. App-side
/// only, never serialized (MO-STRUCT-001).
class LeaveAttachmentDto {
  LeaveAttachmentDto({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;

  /// Extensions the backend accepts (PDF, JPEG, PNG).
  static const List<String> allowedExtensions = ['pdf', 'jpg', 'jpeg', 'png'];

  String get extension => name.contains('.')
      ? name.substring(name.lastIndexOf('.') + 1).toLowerCase()
      : '';

  bool get isImage => const ['jpg', 'jpeg', 'png'].contains(extension);

  /// MIME type the backend checks on upload.
  String get contentType => switch (extension) {
    'pdf' => 'application/pdf',
    'png' => 'image/png',
    _ => 'image/jpeg',
  };

  factory LeaveAttachmentDto.fake() => LeaveAttachmentDto(
    name: 'certificate.pdf',
    bytes: Uint8List.fromList([37, 80, 68, 70]),
  );
}
