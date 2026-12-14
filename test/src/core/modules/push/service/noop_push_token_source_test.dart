import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/modules/push/service/noop_push_token_source.dart';
import 'package:hr_mobile/src/core/modules/push/service/push_token_source.dart';

void main() {
  group('NoopPushTokenSource', () {
    test('given [default source], when [currentToken], then null', () async {
      final PushTokenSource source = NoopPushTokenSource();

      expect(await source.currentToken(), isNull);
    });

    test(
      'given [default source], when [onTokenRefresh], then never emits',
      () async {
        expect(await NoopPushTokenSource().onTokenRefresh.isEmpty, isTrue);
      },
    );
  });
}
