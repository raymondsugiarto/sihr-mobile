import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Flavor { local, sit, uat, prod }

/// Active flavor and its typed runtime config (MO-ENV-002).
class F {
  static Flavor appFlavor = Flavor.local;

  static String get name => appFlavor.name;

  static bool get isProd => appFlavor == Flavor.prod;

  /// Env file bundled for this flavor.
  static String get envFile => '.env.$name';

  /// HR API base URL including `/api/v1`.
  static String get apiBaseUrl => dotenv.get('API_BASE_URL');

  /// Network timeout in seconds.
  static int get apiTimeoutSeconds =>
      int.tryParse(dotenv.get('API_TIMEOUT_SECONDS', fallback: '20')) ?? 20;

  /// Whether HTTP method/URL/status lines are logged (never headers or bodies).
  static bool get networkLogEnabled =>
      !isProd && dotenv.get('NETWORK_LOG', fallback: 'false') == 'true';

  static String get title => switch (appFlavor) {
    Flavor.prod => 'siHR',
    _ => 'siHR ${name.toUpperCase()}',
  };
}
