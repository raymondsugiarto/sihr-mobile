import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';

void main() {
  LeaveAttachmentDto file(String name) =>
      LeaveAttachmentDto(name: name, bytes: Uint8List(0));

  group('LeaveAttachmentDto', () {
    test('given [pdf], when [contentType], then is application/pdf', () {
      expect(file('a.PDF').contentType, 'application/pdf');
      expect(file('a.pdf').isImage, isFalse);
    });

    test('given [png], when [contentType], then is image/png', () {
      expect(file('a.png').contentType, 'image/png');
      expect(file('a.png').isImage, isTrue);
    });

    test('given [jpg or jpeg], when [contentType], then is image/jpeg', () {
      expect(file('a.jpg').contentType, 'image/jpeg');
      expect(file('a.jpeg').contentType, 'image/jpeg');
      expect(file('a.jpeg').isImage, isTrue);
    });

    test('given [no extension], when [extension], then is empty', () {
      expect(file('scan').extension, '');
    });
  });
}
