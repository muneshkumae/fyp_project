import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/routes/app_routes.dart';

/// Model representing a quick-checker card on the Home Dashboard.
class HomeFeatureModel {
  const HomeFeatureModel({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.route,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String route;

  static const List<HomeFeatureModel> quickCheckers = [
    HomeFeatureModel(
      icon: Icons.sms_outlined,
      iconColor: AppColors.brightBlue,
      title: 'SMS Checker',
      subtitle: 'Check suspicious SMS messages',
      route: AppRoutes.smsChecker,
    ),
    HomeFeatureModel(
      icon: Icons.link_rounded,
      iconColor: AppColors.indigoBlue,
      title: 'Check Link',
      subtitle: 'Verify URLs before you click',
      route: AppRoutes.linkChecker,
    ),
    HomeFeatureModel(
      icon: Icons.phone_in_talk_outlined,
      iconColor: AppColors.successGreen,
      title: 'Phone Number\nChecker',
      subtitle: 'Identify unknown callers',
      route: AppRoutes.phoneChecker,
    ),
    HomeFeatureModel(
      icon: Icons.mark_email_read_outlined,
      iconColor: AppColors.dangerRed,
      title: 'Email Scam\nChecker',
      subtitle: 'Check if an email is safe',
      route: AppRoutes.emailChecker,
    ),
  ];
}
