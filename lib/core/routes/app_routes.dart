import 'package:flutter/material.dart';
import 'package:scam_shield/features/activity/view/saved_reports_view.dart';
import 'package:scam_shield/features/activity/view/scan_history_details_view.dart';
import 'package:scam_shield/features/activity/view/scan_history_view.dart';
import 'package:scam_shield/features/auth/view/check_email_view.dart';
import 'package:scam_shield/features/auth/view/create_new_password_view.dart';
import 'package:scam_shield/features/auth/view/forgot_password_view.dart';
import 'package:scam_shield/features/auth/view/login_view.dart';
import 'package:scam_shield/features/auth/view/password_reset_success_view.dart';
import 'package:scam_shield/features/auth/view/signup_view.dart';
import 'package:scam_shield/features/main_shell/view/main_shell_view.dart';
import 'package:scam_shield/features/onboarding/view/onboarding_view.dart';
import 'package:scam_shield/features/profile/view/about_view.dart';
import 'package:scam_shield/features/profile/view/change_password_view.dart';
import 'package:scam_shield/features/profile/view/edit_profile_view.dart';
import 'package:scam_shield/features/profile/view/help_support_view.dart';
import 'package:scam_shield/features/profile/view/language_selection_view.dart';
import 'package:scam_shield/features/profile/view/notifications_view.dart';
import 'package:scam_shield/features/profile/view/profile_view.dart';
import 'package:scam_shield/features/profile/view/settings_view.dart';
import 'package:scam_shield/features/report/view/fraud_report_view.dart';
import 'package:scam_shield/features/safety/view/emergency_guidance_view.dart';
import 'package:scam_shield/features/safety/view/safety_tips_view.dart';
import 'package:scam_shield/features/scan/model/checker_screen_config.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';
import 'package:scam_shield/features/scan/view/checker_view.dart';
import 'package:scam_shield/features/scan/view/detection_details_view.dart';
import 'package:scam_shield/features/scan/view/scan_result_view.dart';
import 'package:scam_shield/features/splash/view/splash_view.dart';

/// Centralized route names and route generator for all ScamShield UI screens.
class AppRoutes {
  AppRoutes._();

  // Entry & Onboarding
  static const String splash = '/';
  static const String onboarding = '/onboarding';

  // Auth Flow
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String checkEmail = '/check-email';
  static const String createNewPassword = '/create-new-password';
  static const String passwordResetSuccess = '/password-reset-success';

  // Main App Shell
  static const String mainShell = '/main';

  // Checkers & Scan Results
  static const String smsChecker = '/sms-checker';
  static const String linkChecker = '/link-checker';
  static const String phoneChecker = '/phone-checker';
  static const String emailChecker = '/email-checker';
  static const String scanResult = '/scan-result';
  static const String detectionDetails = '/detection-details';

  // Reports, History & Safety
  static const String fraudReport = '/fraud-report';
  static const String scanHistory = '/scan-history';
  static const String scanHistoryDetails = '/scan-history-details';
  static const String savedReports = '/saved-reports';
  static const String safetyTips = '/safety-tips';
  static const String emergencyGuidance = '/emergency-guidance';

  // Profile & Settings
  static const String userProfile = '/user-profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String language = '/language';
  static const String notifications = '/notifications';
  static const String changePassword = '/change-password';
  static const String helpSupport = '/help-support';
  static const String about = '/about';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Object? args = settings.arguments;

    switch (settings.name) {
      case splash:
        return _page(const SplashView(), settings);
      case onboarding:
        return _page(const OnboardingView(), settings);
      case login:
        return _page(const LoginView(), settings);
      case signup:
        return _page(const SignUpView(), settings);
      case forgotPassword:
        return _page(const ForgotPasswordView(), settings);
      case checkEmail:
        return _page(
          CheckEmailView(email: args is String ? args : 'you@example.com'),
          settings,
        );
      case createNewPassword:
        return _page(const CreateNewPasswordView(), settings);
      case passwordResetSuccess:
        return _page(const PasswordResetSuccessView(), settings);
      case mainShell:
        return _page(
          MainShellView(initialIndex: args is int ? args : 0),
          settings,
        );
      case smsChecker:
        return _page(
          const DedicatedCheckerView(config: CheckerScreenConfig.sms),
          settings,
        );
      case linkChecker:
        return _page(
          const DedicatedCheckerView(config: CheckerScreenConfig.link),
          settings,
        );
      case phoneChecker:
        return _page(
          const DedicatedCheckerView(config: CheckerScreenConfig.phone),
          settings,
        );
      case emailChecker:
        return _page(
          const DedicatedCheckerView(config: CheckerScreenConfig.email),
          settings,
        );
      case scanResult:
        return _page(
          ScanResultView(record: args is ScanRecordModel ? args : null),
          settings,
        );
      case detectionDetails:
        return _page(
          DetectionDetailsView(record: args is ScanRecordModel ? args : null),
          settings,
        );
      case fraudReport:
        return _page(const FraudReportView(), settings);
      case scanHistory:
        return _page(const ScanHistoryView(), settings);
      case scanHistoryDetails:
        return _page(
          ScanHistoryDetailsView(
            record: args is ScanRecordModel ? args : null,
          ),
          settings,
        );
      case savedReports:
        return _page(const SavedReportsView(), settings);
      case safetyTips:
        return _page(const SafetyTipsView(), settings);
      case emergencyGuidance:
        return _page(const EmergencyGuidanceView(), settings);
      case userProfile:
        return _page(const UserProfileView(), settings);
      case editProfile:
        return _page(const EditProfileView(), settings);
      case AppRoutes.settings:
        return _page(const SettingsView(), settings);
      case language:
        return _page(const LanguageSelectionView(), settings);
      case notifications:
        return _page(const NotificationsView(), settings);
      case changePassword:
        return _page(const ChangePasswordView(), settings);
      case helpSupport:
        return _page(const HelpSupportView(), settings);
      case about:
        return _page(const AboutView(), settings);
      default:
        return _page(const SplashView(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _page(
    Widget child,
    RouteSettings settings,
  ) {
    return MaterialPageRoute<dynamic>(
      builder: (_) => child,
      settings: settings,
    );
  }
}
