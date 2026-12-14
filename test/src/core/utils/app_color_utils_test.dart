import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mobile/src/core/utils/app_color_utils.dart';

void main() {
  group('AppColorUtils', () {
    const fallback = Color(0xFF000000);

    test('given [#RRGGBB], when [fromHex], then parses an opaque color', () {
      expect(
        AppColorUtils.fromHex('#2563EB', fallback),
        const Color(0xFF2563EB),
      );
    });

    test(
      'given [invalid input], when [fromHex], then returns the fallback',
      () {
        expect(AppColorUtils.fromHex(null, fallback), fallback);
        expect(AppColorUtils.fromHex('#123', fallback), fallback);
        expect(AppColorUtils.fromHex('#GGGGGG', fallback), fallback);
      },
    );
  });
}
