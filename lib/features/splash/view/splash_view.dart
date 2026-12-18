import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/features/splash/viewmodel/splash_view_model.dart';

/// Screen 01 — ScamShield Splash Screen.
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  late final SplashViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = SplashViewModel();
    _viewModel.initSplash(
      onNavigate: (route) {
        if (!mounted) return;
        Navigator.of(context).pushReplacementNamed(route);
      },
    );
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final model = _viewModel.model;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.splashGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
              vertical: AppConstants.paddingXLarge,
            ),
            child: Column(
              children: [
                const Spacer(),
                // TODO: Replace with exported ScamShield logo asset when available.
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.lightSkyBlue.withValues(alpha: 0.45),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.verified_user_rounded,
                    size: 52,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingLarge),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    model.appName,
                    textAlign: TextAlign.center,
                    style: AppTypography.splashLogo,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    model.tagline,
                    textAlign: TextAlign.center,
                    style: AppTypography.splashTagline,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.white.withValues(alpha: 0.85),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
