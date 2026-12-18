import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_typography.dart';

enum RiskStatus { safe, warning, highRisk, fraud }

/// Pill badge displaying scan status (Safe, Warning, High Risk, Fraud).
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.status,
    this.customLabel,
  });

  final RiskStatus status;
  final String? customLabel;

  @override
  Widget build(BuildContext context) {
    final (String label, Color bg, Color fg) = switch (status) {
      RiskStatus.safe => (
          'Safe',
          AppColors.softGreen.withValues(alpha: 0.25),
          AppColors.darkGreen,
        ),
      RiskStatus.warning => (
          'Warning',
          AppColors.warningAmber.withValues(alpha: 0.22),
          const Color(0xFF9A6B00),
        ),
      RiskStatus.highRisk => (
          'High Risk',
          AppColors.dangerRed.withValues(alpha: 0.14),
          AppColors.dangerRed,
        ),
      RiskStatus.fraud => (
          'Fraud',
          AppColors.dangerRed.withValues(alpha: 0.14),
          AppColors.dangerRed,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        customLabel ?? label,
        style: AppTypography.caption.copyWith(
          color: fg,
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
      ),
    );
  }
}
