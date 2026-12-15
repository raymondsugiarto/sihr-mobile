import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/document/service/platform_document_sharer.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  late Directory root;

  setUp(() => root = Directory.systemTemp.createTempSync('sharer_test_'));

  tearDown(() => root.deleteSync(recursive: true));

  PlatformDocumentSharer build(ShareLauncher launcher) =>
      PlatformDocumentSharer.withSeams(
        tempDirectory: () async => root,
        launcher: launcher,
      );

  group('PlatformDocumentSharer', () {
    test('given [platform seams], when [constructed], then builds', () {
      expect(PlatformDocumentSharer(), isA<PlatformDocumentSharer>());
    });

    group('safeFileName', () {
      test('given [plain name], when [safeFileName], then unchanged', () {
        expect(
          PlatformDocumentSharer.safeFileName('payslip-2026-11.pdf'),
          'payslip-2026-11.pdf',
        );
      });

      test('given [path or odd chars], when [safeFileName], then cleaned', () {
        expect(
          PlatformDocumentSharer.safeFileName('../../etc/pass wd.pdf'),
          'pass_wd.pdf',
        );
        expect(PlatformDocumentSharer.safeFileName(r'a\b\c:d.pdf'), 'c_d.pdf');
      });

      test('given [empty or dots], when [safeFileName], then generic', () {
        expect(PlatformDocumentSharer.safeFileName(''), 'document');
        expect(PlatformDocumentSharer.safeFileName('..'), 'document');
        expect(PlatformDocumentSharer.safeFileName('a/'), 'document');
      });
    });

    group('share', () {
      test(
        'given [bytes], when [share], then hands a private file to the sheet and deletes it',
        () async {
          late String path;
          late List<int> written;
          String? mime;
          final sharer = build((params) async {
            final file = params.files!.single;
            path = file.path;
            mime = file.mimeType;
            written = File(path).readAsBytesSync();
            expect(path.startsWith(root.path), isTrue);
            expect(path.endsWith('payslip-2026-11.pdf'), isTrue);
            return ShareResult.unavailable;
          });

          await sharer.share(
            bytes: Uint8List.fromList([1, 2, 3]),
            fileName: 'payslip-2026-11.pdf',
            mimeType: 'application/pdf',
          );

          expect(written, [1, 2, 3]);
          expect(mime, 'application/pdf');
          expect(File(path).existsSync(), isFalse);
          expect(root.listSync(), isEmpty);
        },
      );

      test(
        'given [a failing share sheet], when [share], then rethrows and still deletes the file',
        () async {
          final sharer = build((_) async => throw StateError('no target'));

          await expectLater(
            sharer.share(
              bytes: Uint8List.fromList([1]),
              fileName: 'a.pdf',
              mimeType: 'application/pdf',
            ),
            throwsStateError,
          );

          expect(root.listSync(), isEmpty);
        },
      );
    });
  });
}
