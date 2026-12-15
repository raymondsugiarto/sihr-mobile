import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/painting.dart';
import 'package:hr_mobile/src/core/modules/document/service/document_sharer.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Resolves the app-private temporary directory.
typedef TempDirectoryProvider = Future<Directory> Function();

/// Opens the platform share sheet for [params].
typedef ShareLauncher = Future<ShareResult> Function(ShareParams params);

/// [DocumentSharer] backed by `path_provider` and `share_plus`.
///
/// The bytes are written to a fresh directory inside the app's private temp
/// directory (never external or public storage), shared, and deleted again
/// whether or not the share succeeds.
@Singleton(as: DocumentSharer)
class PlatformDocumentSharer implements DocumentSharer {
  PlatformDocumentSharer()
    : _tempDirectory = getTemporaryDirectory,
      _launcher = SharePlus.instance.share;

  /// For tests: inject the platform seams.
  PlatformDocumentSharer.withSeams({
    required TempDirectoryProvider tempDirectory,
    required ShareLauncher launcher,
  }) : _tempDirectory = tempDirectory,
       _launcher = launcher;

  final TempDirectoryProvider _tempDirectory;
  final ShareLauncher _launcher;

  /// Keeps only the last path segment and safe characters, so a file name can
  /// never escape the temp directory.
  static String safeFileName(String fileName) {
    final base = fileName.split(RegExp(r'[\\/]')).last;
    final cleaned = base.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    return cleaned.replaceAll('.', '').isEmpty ? 'document' : cleaned;
  }

  @override
  Future<void> share({
    required Uint8List bytes,
    required String fileName,
    required String mimeType,
    Rect? origin,
  }) async {
    final root = await _tempDirectory();
    final directory = await root.createTemp('document_');
    try {
      final file = File('${directory.path}/${safeFileName(fileName)}');
      await file.writeAsBytes(bytes, flush: true);
      await _launcher(
        ShareParams(
          files: [XFile(file.path, mimeType: mimeType)],
          sharePositionOrigin: origin,
        ),
      );
    } finally {
      await directory.delete(recursive: true);
    }
  }
}
