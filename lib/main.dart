import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_strings.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: Firebase Initialization
  // Add `firebase_core` to pubspec.yaml, configure via `flutterfire configure`,
  // then uncomment the following:
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  runApp(const ScamShieldApp());
}

class ScamShieldApp extends StatelessWidget {
  const ScamShieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
