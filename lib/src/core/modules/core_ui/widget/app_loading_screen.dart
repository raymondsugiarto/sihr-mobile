import 'package:material_ui/material_ui.dart';

/// Centered loading indicator for a whole screen or section.
class AppLoadingScreen extends StatelessWidget {
  const AppLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
