import 'package:get_it/get_it.dart';
import 'package:hr_mobile/src/config/injection/injection.config.dart';
import 'package:injectable/injectable.dart';

final GetIt getIt = GetIt.instance;

/// Registers every `@singleton`/`@injectable` class (MO-DI-001).
@InjectableInit()
Future<void> configureDependencies() => getIt.init();
