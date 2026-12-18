import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';

/// Screen 39 — About ScamShield View.
class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(title: 'About ScamShield'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'What is ScamShield?',
              style: AppTypography.headingMedium.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'ScamShield helps you detect fake links, suspicious SMS, scam calls, and phishing emails to stay protected from online fraud.',
              style: AppTypography.bodyMedium,
            ),
            const SizedBox(height: 18),
            const _AboutCard(
              title: 'Our Mission',
              body:
                  'We strive to protect everyday users from digital scams through accessible detection and awareness.',
            ),
            const _AboutCard(
              title: 'How It Works',
              body:
                  'Scan links, messages, phone numbers, and emails in seconds and view clear risk guidance.',
            ),
            const _AboutCard(
              title: 'Stay Protected',
              body:
                  'Use our safety tips, emergency checklist, and community fraud reporting to help keep everyone safe.',
            ),
            const SizedBox(height: 24),
            Text(
              'Version 1.0.0',
              textAlign: TextAlign.center,
              style: AppTypography.caption.copyWith(color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(body, style: AppTypography.caption),
        ],
      ),
    );
  }
}
