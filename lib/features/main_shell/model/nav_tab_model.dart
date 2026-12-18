import 'package:flutter/material.dart';

/// Model describing a bottom navigation tab in MainShell.
class NavTabModel {
  const NavTabModel({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;

  static const List<NavTabModel> tabs = [
    NavTabModel(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    NavTabModel(
      label: 'Scan Message',
      icon: Icons.sms_outlined,
      activeIcon: Icons.sms_rounded,
    ),
    NavTabModel(
      label: 'Check Link',
      icon: Icons.link_outlined,
      activeIcon: Icons.link_rounded,
    ),
    NavTabModel(
      label: 'Recent Activity',
      icon: Icons.history_outlined,
      activeIcon: Icons.history_rounded,
    ),
    NavTabModel(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];
}
