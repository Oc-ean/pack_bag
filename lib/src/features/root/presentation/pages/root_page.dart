import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:solar_icons/solar_icons.dart';

class RootPage extends StatelessWidget {
  RootPage({
    Key? key,
    required StatefulNavigationShell statefulNavigationShell,
  }) : super(key: key ?? const ValueKey<String>('RootPage')) {
    navigationShell = statefulNavigationShell;
  }

  static late StatefulNavigationShell navigationShell;

  static void goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  final _destinations = [
    const NavDestination(
      label: 'My Trips',
      icon: Icons.luggage_outlined,
      activeIcon: Icons.luggage,
    ),
    const NavDestination(
      label: 'Explore',
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore,
    ),
    const NavDestination(
      label: 'Settings',
      icon: SolarIconsOutline.settings,
      activeIcon: SolarIconsBold.settings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        elevation: 4,
        type: BottomNavigationBarType.fixed,
        items: _destinations
            .map(
              (destination) => BottomNavigationBarItem(
                icon: Icon(destination.icon),
                label: destination.label,
                activeIcon: destination.activeIcon != null
                    ? Icon(destination.activeIcon)
                    : null,
              ),
            )
            .toList(),
        currentIndex: navigationShell.currentIndex,
        onTap: goBranch,
      ),
    );
  }
}
