import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/safety/viewmodel/safety_view_model.dart';

/// Screen 31 — Emergency Guidance View.
class EmergencyGuidanceView extends StatefulWidget {
  const EmergencyGuidanceView({super.key});

  @override
  State<EmergencyGuidanceView> createState() => _EmergencyGuidanceViewState();
}

class _EmergencyGuidanceViewState extends State<EmergencyGuidanceView> {
  final SafetyViewModel _viewModel = SafetyViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final steps = _viewModel.emergencySteps;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(title: 'Emergency Guidance'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.dangerRed.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                border: Border.all(
                  color: AppColors.dangerRed.withValues(alpha: 0.35),
                ),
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
                      'If you clicked a scam link - Act quickly. Stay calm.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.dangerRed,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Immediate Steps',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 10),
            ...steps.map(
              (s) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius:
                      BorderRadius.circular(AppConstants.radiusMedium),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.primary,
                      child: Text(
                        s.stepNumber,
                        style: AppTypography.caption.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.title,
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(s.description, style: AppTypography.caption),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            PrimaryButton(
              label: 'Take Action Now',
              icon: Icons.sos_rounded,
              backgroundColor: AppColors.dangerRed,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.fraudReport),
            ),
            const SizedBox(height: 18),
            Text(
              'Emergency Contacts',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(
                  child: _EmergencyContactTile(
                    icon: Icons.account_balance_rounded,
                    label: 'Bank',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _EmergencyContactTile(
                    icon: Icons.security_rounded,
                    label: 'Cyber Crime',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _EmergencyContactTile(
                    icon: Icons.groups_rounded,
                    label: 'Family/Help',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Go Back',
              isOutlined: true,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmergencyContactTile extends StatelessWidget {
  const _EmergencyContactTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.vibrantBlue,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.white, size: 28),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.caption.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
