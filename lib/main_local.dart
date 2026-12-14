import 'package:hr_mobile/flavors.dart';
import 'package:hr_mobile/main.dart' as app;

void main() {
  F.appFlavor = Flavor.local;
  app.runMain();
}
