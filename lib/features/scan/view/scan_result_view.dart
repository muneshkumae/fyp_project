import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/core/widgets/status_badge.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Screen 14 — Scan Result View (Scam Detected / Safe Result).
class ScanResultView extends StatelessWidget {
  const ScanResultView({super.key, this.record});

  final ScanRecordModel? record;

  @override
  Widget build(BuildContext context) {
    final ScanRecordModel item = record ??
        const ScanRecordModel(
          id: 'default',
          type: ScanType.link,
          title: 'Scam Detected!',
          contentPreview: 'https://login-secure-update.com/verify',
          timestamp: 'Today, 14:32',
          status: RiskStatus.highRisk,
          riskLevel: 'High',
          domainAge: '2 days',
          sslStatus: 'Not Secure / Unverified',
          recommendedAction:
              'Do not click this link! Avoid entering personal information, passwords, or bank details.',
        );

    final bool isDanger = item.status != RiskStatus.safe;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(title: 'Scan Result'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: (isDanger ? AppColors.dangerRed : AppColors.successGreen)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                border: Border.all(
                  color:
                      (isDanger ? AppColors.dangerRed : AppColors.successGreen)
                          .withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor:
                        isDanger ? AppColors.dangerRed : AppColors.successGreen,
                    child: Icon(
                      isDanger
                          ? Icons.gpp_bad_rounded
                          : Icons.verified_user_rounded,
                      color: AppColors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.title,
                    style: AppTypography.headingMedium.copyWith(
                      color:
                          isDanger ? AppColors.dangerRed : AppColors.darkGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isDanger
                        ? 'This content may be suspicious and could be a phishing attempt.'
                        : 'No threats detected. This content appears safe.',
                    textAlign: TextAlign.center,
                    style: AppTypography.caption,
                  ),
                  const SizedBox(height: 10),
                  StatusBadge(status: item.status),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.contentPreview,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Divider(height: 22),
                  _InfoRow(label: 'Risk Level', value: item.riskLevel),
                  if (item.domainAge != null)
                    _InfoRow(label: 'Domain Age', value: item.domainAge!),
                  if (item.sslStatus != null)
                    _InfoRow(label: 'SSL Certificate', value: item.sslStatus!),
                  _InfoRow(label: 'Detected On', value: item.timestamp),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.dangerRed.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: AppColors.dangerRed,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item.recommendedAction,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.darkSlate,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Scan Another',
              backgroundColor: AppColors.vibrantBlue,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 10),
            PrimaryButton(
              label: 'Copy Content',
              isOutlined: true,
              icon: Icons.copy_rounded,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: item.contentPreview));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Copied to clipboard')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.caption),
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
