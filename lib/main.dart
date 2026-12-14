import 'dart:developer';
import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hr_mobile/app.dart';
import 'package:hr_mobile/flavors.dart';
import 'package:hr_mobile/src/config/injection/injection.dart';
import 'package:hr_mobile/src/core/modules/push/service/push_registration_service.dart';
import 'package:hr_mobile/src/core/modules/session/service/session_service.dart';

/// Shared startup for every flavor entry point (`main_<flavor>.dart`).
Future<void> runMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  _handleUncaughtErrors();
  await EasyLocalization.ensureInitialized();
  await dotenv.load(fileName: F.envFile);
  await configureDependencies();
  await getIt<SessionService>().load();
  getIt<PushRegistrationService>().start();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('id')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      useOnlyLangCode: true,
      child: const App(),
    ),
  );
}

/// Uncaught errors are logged without personal data. Crashlytics (MO-LOG-002)
/// is wired here once a Firebase project exists.
void _handleUncaughtErrors() {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    log(
      'flutter error',
      name: 'app',
      error: details.exception,
      stackTrace: details.stack,
    );
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    log('uncaught error', name: 'app', error: error, stackTrace: stack);
    return true;
  };
}

/// Defaults to the `local` flavor (`flutter run` without `-t`).
void main() => runMain();
