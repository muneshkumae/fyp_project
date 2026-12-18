import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_strings.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/core/widgets/scam_shield_logo.dart';

/// Screen 10 — Password Reset Successful View.
class PasswordResetSuccessView extends StatelessWidget {
  const PasswordResetSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            children: [
              const SizedBox(height: 12),
              const Center(child: ScamShieldHeaderLogo()),
              const Spacer(),
              Container(
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  color: AppColors.softGreen.withValues(alpha: 0.75),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.successGreen,
                    width: 4,
                  ),
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 72,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                AppStrings.passwordResetSuccess,
                textAlign: TextAlign.center,
                style: AppTypography.headingMedium.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                AppStrings.passwordResetSuccessSubtitle,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium,
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Back to Login',
                onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                  AppRoutes.login,
                  (route) => false,
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
