import 'package:flutter/material.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Configuration model for the 4 dedicated checker screens (Screens 21-24).
class CheckerScreenConfig {
  const CheckerScreenConfig({
    required this.appBarTitle,
    required this.heading,
    required this.subtitle,
    required this.inputHint,
    required this.icon,
    required this.inputIcon,
    required this.scanType,
    this.keyboardType = TextInputType.text,
  });

  final String appBarTitle;
  final String heading;
  final String subtitle;
  final String inputHint;
  final IconData icon;
  final IconData inputIcon;
  final ScanType scanType;
  final TextInputType keyboardType;

  static const sms = CheckerScreenConfig(
    appBarTitle: 'SMS Scam Checker',
    heading: 'Check if an SMS is a Scam',
    subtitle:
        "Paste the SMS content below and we'll check if it's safe or suspicious.",
    inputHint: 'Enter SMS content... (e.g. Congratulations you won...)',
    icon: Icons.description_rounded,
    inputIcon: Icons.article_outlined,
    scanType: ScanType.message,
  );

  static const link = CheckerScreenConfig(
    appBarTitle: 'Phishing Link Checker',
    heading: 'Check if a Link is a Phishing Scam',
    subtitle:
        "Paste the link below and we'll check if it's safe or suspicious.",
    inputHint: 'Enter link here... (e.g. https://example.com)',
    icon: Icons.link_rounded,
    inputIcon: Icons.link_rounded,
    scanType: ScanType.link,
    keyboardType: TextInputType.url,
  );

  static const phone = CheckerScreenConfig(
    appBarTitle: 'Phone Number Checker',
    heading: 'Check if a Phone Number is a Scam',
    subtitle:
        "Enter the phone number below and we'll check if it looks suspicious.",
    inputHint: 'Enter phone number...',
    icon: Icons.phone_android_rounded,
    inputIcon: Icons.phone_outlined,
    scanType: ScanType.phone,
    keyboardType: TextInputType.phone,
  );

  static const email = CheckerScreenConfig(
    appBarTitle: 'Email Scam Checker',
    heading: 'Check if an Email is a Scam',
    subtitle:
        "Paste the email address below and we'll check if it's safe or suspicious.",
    inputHint: 'Enter email address here...',
    icon: Icons.alternate_email_rounded,
    inputIcon: Icons.email_outlined,
    scanType: ScanType.email,
    keyboardType: TextInputType.emailAddress,
  );
}
