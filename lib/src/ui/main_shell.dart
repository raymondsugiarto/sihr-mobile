import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hr_mobile/src/core/modules/consent/widget/location_consent_gate.dart';
import 'package:hr_mobile/src/core/style/app_size.dart';
import 'package:hr_mobile/src/router/app_route.dart';

/// Bottom navigation around the four employee tabs.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const List<AppRoute> tabs = [
    AppRoute.clockAttendance,
    AppRoute.searchAttendance,
    AppRoute.searchRoster,
    AppRoute.detailProfile,
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LocationConsentGate(
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: scheme.outlineVariant,
                width: AppSize.border,
              ),
            ),
          ),
          child: NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),
            destinations: [
              for (final tab in tabs)
                NavigationDestination(
                  icon: Icon(tab.meta.icon),
                  selectedIcon: Icon(tab.meta.selectedIcon ?? tab.meta.icon),
                  label: tab.title.tr(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
