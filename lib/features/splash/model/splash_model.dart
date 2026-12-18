import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_strings.dart';

/// Model holding configuration/data for Screen 01 (Splash Screen).
class SplashModel {
  const SplashModel({
    this.appName = AppStrings.appName,
    this.tagline = AppStrings.appTagline,
    this.duration = AppConstants.splashDuration,
  });

  final String appName;
  final String tagline;
  final Duration duration;
}
