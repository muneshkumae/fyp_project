/// Centralized UI strings and labels for ScamShield.
class AppStrings {
  AppStrings._();

  // Brand / Screen 01 (Splash)
  static const String appName = 'ScamShield';
  static const String appTagline = 'Protecting You From Scams';
  static const String stayAlertStaySafe = 'Stay Alert, Stay Safe';

  // Onboarding (Screens 02-04)
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String continueText = 'Continue';

  // Auth (Screens 05-10)
  static const String welcomeBack = 'Welcome Back';
  static const String loginSubtitle =
      'Log in to continue protecting yourself from scams.';
  static const String createAccount = 'Create Account';
  static const String signUpSubtitle =
      'Join ScamShield to protect yourself from scams.';
  static const String forgotPasswordTitle = 'Forgot Password?';
  static const String forgotPasswordSubtitle =
      'Enter your email to reset password';
  static const String checkYourEmail = 'Check Your Email';
  static const String createNewPassword = 'Create New Password';
  static const String passwordResetSuccess = 'Password Reset Successful';
  static const String passwordResetSuccessSubtitle =
      'Your password has been changed successfully';

  // Home & Main Tabs
  static const String homeTitle = 'ScamShield Dashboard';
  static const String thinkBeforeYouClick = 'Think Before You Click!';
  static const String heroSubtitle =
      'Scan suspicious links, messages & stay safe from scams.';
  static const String uiOnlyNotice =
      'UI-only mode active. Firebase Auth & Firestore will be connected here.';
}
