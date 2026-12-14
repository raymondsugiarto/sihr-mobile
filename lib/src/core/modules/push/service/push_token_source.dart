/// Where the device push token comes from. The app ships a no-op source; a
/// Firebase (or other) implementation is plugged in later, see README.
abstract class PushTokenSource {
  /// The current push token, or null while none is available.
  Future<String?> currentToken();

  /// Emits a new token whenever the platform rotates it.
  Stream<String> get onTokenRefresh;
}
