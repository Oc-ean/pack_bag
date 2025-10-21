import 'package:flutter/material.dart';

class NavDestination {
  final String label;
  final IconData icon;
  final IconData? activeIcon;
  final int? index;

  const NavDestination({
    required this.label,
    required this.icon,
    this.activeIcon,
    this.index,
  });
}
