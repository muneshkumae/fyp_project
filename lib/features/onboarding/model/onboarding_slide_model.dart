import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';

/// Model representing an individual slide in Onboarding (Screens 02-04).
class OnboardingSlideModel {
  const OnboardingSlideModel({
    required this.title,
    required this.subtitle,
    required this.badgeIcon,
    required this.badgeColor,
  });

  final String title;
  final String subtitle;
  final IconData badgeIcon;
  final Color badgeColor;

  static const List<OnboardingSlideModel> defaultSlides = [
    OnboardingSlideModel(
      title: 'Stay Safe Online',
      subtitle:
          'Detect and block scams in messages, calls, and links. Stay protected 24/7 with smart security.',
      badgeIcon: Icons.check_rounded,
      badgeColor: AppColors.successGreen,
    ),
    OnboardingSlideModel(
      title: 'Block Scam Calls',
      subtitle: 'Identify fraudulent callers before you answer.',
      badgeIcon: Icons.phone_disabled_rounded,
      badgeColor: AppColors.dangerRed,
    ),
    OnboardingSlideModel(
      title: 'Stay Protected 24/7',
      subtitle:
          'Get real-time alerts and continuous protection on your device.',
      badgeIcon: Icons.notifications_active_rounded,
      badgeColor: AppColors.brightBlue,
    ),
  ];
}
