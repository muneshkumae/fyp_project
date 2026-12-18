import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/core/widgets/status_badge.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Screen 26 — Detection Details (Likely Scam) View.
class DetectionDetailsView extends StatelessWidget {
  const DetectionDetailsView({super.key, this.record});

  final ScanRecordModel? record;

  @override
  Widget build(BuildContext context) {
    final item = record ??
        const ScanRecordModel(
          id: 'det_1',
          type: ScanType.message,
          title: 'Likely Scam',
          contentPreview: 'Your account has been locked. Verify immediately.',
          timestamp: 'Today, 10:15 AM',
          status: RiskStatus.highRisk,
          riskLevel: 'High',
          recommendedAction:
              'Do not click on this link, reply to the message, or share any personal information.',
        );

    final bool isSafe = item.status == RiskStatus.safe;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(title: 'Detection Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: (isSafe ? AppColors.successGreen : AppColors.dangerRed)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                border: Border.all(
                  color: (isSafe ? AppColors.successGreen : AppColors.dangerRed)
                      .withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor:
                        isSafe ? AppColors.successGreen : AppColors.dangerRed,
                    child: Icon(
                      isSafe ? Icons.check_rounded : Icons.gpp_bad_rounded,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isSafe ? 'Looks Safe' : 'Likely Scam',
                          style: AppTypography.titleMedium.copyWith(
                            color: isSafe
                                ? AppColors.darkGreen
                                : AppColors.dangerRed,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isSafe
                              ? 'No fraud indicators detected in this input.'
                              : 'This message/link/number shows signs of fraud.',
                          style: AppTypography.caption,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'What We Found',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 8),
            _DetailTile(label: 'Type', value: item.typeLabel),
            _DetailTile(label: 'Content', value: item.contentPreview),
            _DetailTile(label: 'Risk Level', value: item.riskLevel),
            _DetailTile(label: 'Detected On', value: item.timestamp),
            const SizedBox(height: 16),
            Text(
              'Recommended Action',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lightSkyBlue.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.primary,
                    child: Icon(
                      Icons.verified_user_rounded,
                      color: AppColors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.recommendedAction,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.darkSlate,
                        height: 1.4,
                      ),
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

class _DetailTile extends StatelessWidget {
  const _DetailTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Text(label, style: AppTypography.caption),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
