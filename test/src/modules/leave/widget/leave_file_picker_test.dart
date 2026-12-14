import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/modules/leave/model/leave_attachment_dto.dart';
import 'package:hr_mobile/src/modules/leave/widget/leave_file_picker.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

base class _FakePlatformFile extends PlatformFile {
  _FakePlatformFile(this.name, {this.bytes, this.failRead = false});

  @override
  final String name;
  final Uint8List? bytes;
  final bool failRead;

  @override
  Uri get uri => Uri.parse('file:///tmp/$name');

  @override
  XFile get xFile => XFile(uri.toFilePath());

  @override
  int? lengthSync() => bytes?.length;

  @override
  Future<int?> length() async => bytes?.length;

  @override
  Future<Uint8List> readAsBytes() async {
    if (failRead) {
      throw Exception('unreadable');
    }
    return bytes ?? Uint8List(0);
  }

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(bytes ?? Uint8List(0));
}

class _FakeFilePicker extends FilePickerPlatform
    with MockPlatformInterfaceMixin {
  PlatformFile? file;
  Uri? savedUri;
  List<String>? requestedExtensions;
  FileType? requestedType;
  String? savedName;
  String? savedMime;

  @override
  Future<PlatformFile?> pickFile({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    requestedExtensions = allowedExtensions;
    requestedType = type;
    return file;
  }

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    String? dialogTitle,
    String? initialDirectory,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileSaving,
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    savedName = fileName;
    savedMime = mimeType;
    return savedUri;
  }
}

void main() {
  late _FakeFilePicker picker;

  setUp(() {
    picker = _FakeFilePicker();
    FilePickerPlatform.instance = picker;
  });

  group('LeaveFilePicker', () {
    group('pick', () {
      test(
        'given [a file], when success [pick], then returns name and bytes',
        () async {
          picker.file = _FakePlatformFile(
            'note.pdf',
            bytes: Uint8List.fromList([1, 2, 3]),
          );

          final file = await LeaveFilePicker.pick();

          expect(file?.name, 'note.pdf');
          expect(file?.bytes, Uint8List.fromList([1, 2, 3]));
          expect(picker.requestedExtensions, ['pdf', 'jpg', 'jpeg', 'png']);
          expect(picker.requestedType, FileType.custom);
        },
      );

      test('given [cancelled], when [pick], then returns null', () async {
        expect(await LeaveFilePicker.pick(), isNull);
      });

      test(
        'given [unreadable file], when failed [pick], then returns null',
        () async {
          picker.file = _FakePlatformFile('a.pdf', failRead: true);

          expect(await LeaveFilePicker.pick(), isNull);
        },
      );
    });

    group('save', () {
      final file = LeaveAttachmentDto.fake();

      test(
        'given [destination chosen], when [save], then returns true',
        () async {
          picker.savedUri = Uri.parse('file:///tmp/certificate.pdf');

          expect(await LeaveFilePicker.save(file), isTrue);
          expect(picker.savedName, 'certificate.pdf');
          expect(picker.savedMime, 'application/pdf');
        },
      );

      test('given [cancelled], when [save], then returns false', () async {
        expect(await LeaveFilePicker.save(file), isFalse);
      });

      test(
        'given [image or unknown names], when [save], then maps mime types',
        () async {
          picker.savedUri = Uri.parse('file:///tmp/x');

          await LeaveFilePicker.save(
            LeaveAttachmentDto(name: 'a.PNG', bytes: Uint8List(1)),
          );
          expect(picker.savedMime, 'image/png');
          await LeaveFilePicker.save(
            LeaveAttachmentDto(name: 'a.jpeg', bytes: Uint8List(1)),
          );
          expect(picker.savedMime, 'image/jpeg');
          await LeaveFilePicker.save(
            LeaveAttachmentDto(name: 'a.jpg', bytes: Uint8List(1)),
          );
          expect(picker.savedMime, 'image/jpeg');
          await LeaveFilePicker.save(
            LeaveAttachmentDto(name: 'a.bin', bytes: Uint8List(1)),
          );
          expect(picker.savedMime, 'application/octet-stream');
        },
      );
    });
  });
}
