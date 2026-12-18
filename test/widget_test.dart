import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_strings.dart';
import 'package:scam_shield/features/main_shell/view/main_shell_view.dart';
import 'package:scam_shield/main.dart';

void main() {
  testWidgets('Splash navigates to Onboarding and Skip reaches Login',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ScamShieldApp());

    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text(AppStrings.appTagline), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    expect(find.text('Stay Safe Online'), findsOneWidget);

    await tester.tap(find.text(AppStrings.skip));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.welcomeBack), findsOneWidget);
  });

  testWidgets('MainShell switches across all 5 bottom navigation tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: MainShellView()));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.thinkBeforeYouClick), findsOneWidget);

    await tester.tap(find.text('Scan Message'));
    await tester.pumpAndSettle();
    expect(find.text('Check if your\nmessage is safe'), findsOneWidget);

    await tester.tap(find.text('Check Link'));
    await tester.pumpAndSettle();
    expect(find.text('Is This Link Safe?'), findsOneWidget);

    await tester.tap(find.text('Recent Activity'));
    await tester.pumpAndSettle();
    expect(find.text('Messages'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Profile'), findsOneWidget);
  });
}
