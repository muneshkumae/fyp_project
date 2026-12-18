import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/core/widgets/status_badge.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Screen 28 — Scan History Details (Safe Status) View.
class ScanHistoryDetailsView extends StatelessWidget {
  const ScanHistoryDetailsView({super.key, this.record});

  final ScanRecordModel? record;

  @override
  Widget build(BuildContext context) {
    final item = record ??
        const ScanRecordModel(
          id: 'safe_1',
          type: ScanType.email,
          title: 'Safe',
          contentPreview: 'Password reset request - support@service.com',
          timestamp: 'Oct 15, 2024, 14:32',
          status: RiskStatus.safe,
          riskLevel: 'Low Risk - Safe',
          recommendedAction:
              'No action needed. This email is safe. Continue as normal.',
        );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(title: 'Scan History Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 38,
                    backgroundColor: AppColors.successGreen,
                    child: Icon(
                      Icons.verified_user_rounded,
                      color: AppColors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Safe',
                    style: AppTypography.headingMedium.copyWith(
                      color: AppColors.darkGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'No threats detected - Scanned ${item.timestamp}',
                    style: AppTypography.caption,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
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
                    'What We Scanned',
                    style: AppTypography.titleMedium.copyWith(
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _RowItem(label: 'Type', value: item.typeLabel),
                  _RowItem(
                    label: 'Content preview',
                    value: item.contentPreview,
                  ),
                  _RowItem(label: 'Date', value: item.timestamp),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Risk Score', style: AppTypography.caption),
                      StatusBadge(
                        status: RiskStatus.safe,
                        customLabel: item.riskLevel,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lightSkyBlue.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recommended Action',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.recommendedAction,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.darkSlate,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'Go Back',
              backgroundColor: AppColors.vibrantBlue,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _RowItem extends StatelessWidget {
  const _RowItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTypography.caption),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
