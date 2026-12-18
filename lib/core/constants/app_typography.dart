import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';

/// Application typography styles using the Poppins font family.
///
/// Note: Ensure Poppins font files are added under `assets/fonts/` and
/// declared in `pubspec.yaml` (or use `google_fonts`) for exact rendering.
class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Poppins';

  // ---------------------------------------------------------------------------
  // Screen 01 — Splash Screen Typography (from design spec)
  // ---------------------------------------------------------------------------

  /// 1. Logo Text: "ScamShield"
  /// Spec: Poppins, SemiBold, 64px, Weight: 404 (mapped to w600 SemiBold),
  /// Letter spacing: 0%, Color: #FFFFFF
  static const TextStyle splashLogo = TextStyle(
    fontFamily: fontFamily,
    fontSize: 64,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.white,
    height: 1.15,
  );

  /// 2. Tagline: "Protecting You From Scams"
  /// Spec: Poppins, Regular, 24px, Weight: 357 (mapped to w400 Regular),
  /// Letter spacing: 0%, Color: #FFFFFF
  static const TextStyle splashTagline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.white,
    height: 1.3,
  );

  // ---------------------------------------------------------------------------
  // General App Typography Scale (for upcoming screens)
  // ---------------------------------------------------------------------------

  static const TextStyle headingLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textMuted,
  );

  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.white,
  );
}
