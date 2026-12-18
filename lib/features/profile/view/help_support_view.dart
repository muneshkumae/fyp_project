import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';

/// Screen 38 — Help & Support View.
class HelpSupportView extends StatelessWidget {
  const HelpSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(title: 'Help & Support'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'How can we help you?',
              textAlign: TextAlign.center,
              style: AppTypography.headingMedium.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            const AppTextField(
              hintText: 'Search for help...',
              prefixIcon: Icons.search_rounded,
            ),
            const SizedBox(height: 16),
            const _SupportCard(
              title: 'FAQs',
              subtitle: 'Find answers to common questions.',
            ),
            const _SupportCard(
              title: 'Contact Us',
              subtitle: 'Chat or email with our support team.',
            ),
            _SupportCard(
              title: 'Report a Problem',
              subtitle: 'Tell us about an issue or bug.',
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.fraudReport),
            ),
            const SizedBox(height: 12),
            const Text(
              'Still need help?',
              textAlign: TextAlign.center,
              style: AppTypography.caption,
            ),
            const SizedBox(height: 10),
            PrimaryButton(
              label: 'Get Support',
              backgroundColor: AppColors.vibrantBlue,
              onPressed: () {
                // TODO: Firebase Firestore - Create support ticket in `support_tickets`.
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Support request opened.')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportCard extends StatelessWidget {
  const _SupportCard({
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
        border: Border.all(color: AppColors.divider),
      ),
      child: ListTile(
        title: Text(
          title,
          style: AppTypography.bodyLarge.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(subtitle, style: AppTypography.caption),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: AppColors.textMuted,
        ),
        onTap: onTap ?? () {},
      ),
    );
  }
}
