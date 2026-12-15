import 'dart:typed_data';

import 'package:flutter/painting.dart';

/// Hands a document held in memory to the user (share sheet, "open in", save to
/// Files). Features depend on this interface so tests can fake the platform.
abstract class DocumentSharer {
  /// Shares [bytes] as [fileName] ([mimeType], for example `application/pdf`).
  ///
  /// Implementations must keep the document private to the app and remove any
  /// temporary copy once the hand-over is done. [origin] anchors the share
  /// popover on tablets.
  Future<void> share({
    required Uint8List bytes,
    required String fileName,
    required String mimeType,
    Rect? origin,
  });
}
