import 'package:hr_mobile/src/core/modules/push/service/push_token_source.dart';
import 'package:injectable/injectable.dart';

/// Default [PushTokenSource]: no token, so nothing is registered.
@Singleton(as: PushTokenSource)
class NoopPushTokenSource implements PushTokenSource {
  @override
  Future<String?> currentToken() async => null;

  @override
  Stream<String> get onTokenRefresh => const Stream<String>.empty();
}
