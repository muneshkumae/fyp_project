import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';

/// Shield-themed illustration badge used on Onboarding, Auth, Checkers,
/// and Status result screens until custom SVG/PNG assets are exported.
class ShieldBadgeIllustration extends StatelessWidget {
  const ShieldBadgeIllustration({
    super.key,
    required this.mainIcon,
    this.badgeIcon,
    this.badgeColor = AppColors.successGreen,
    this.primaryColor = AppColors.primary,
    this.size = 132,
  });

  final IconData mainIcon;
  final IconData? badgeIcon;
  final Color badgeColor;
  final Color primaryColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size * 0.88,
            height: size * 0.88,
            decoration: BoxDecoration(
              color: AppColors.lightSkyBlue.withValues(alpha: 0.4),
              shape: BoxShape.circle,
              border: Border.all(
                color: primaryColor.withValues(alpha: 0.35),
                width: 3,
              ),
            ),
            child: Icon(
              mainIcon,
              size: size * 0.44,
              color: primaryColor,
            ),
          ),
          if (badgeIcon != null)
            Positioned(
              top: size * 0.08,
              right: size * 0.06,
              child: Container(
                width: size * 0.28,
                height: size * 0.28,
                decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2.5),
                ),
                child: Icon(
                  badgeIcon,
                  size: size * 0.16,
                  color: AppColors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
