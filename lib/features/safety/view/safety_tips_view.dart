import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/features/safety/viewmodel/safety_view_model.dart';

/// Screen 30 — Safety Tips View.
class SafetyTipsView extends StatefulWidget {
  const SafetyTipsView({super.key});

  @override
  State<SafetyTipsView> createState() => _SafetyTipsViewState();
}

class _SafetyTipsViewState extends State<SafetyTipsView> {
  final SafetyViewModel _viewModel = SafetyViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.loadTips();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  IconData _iconForTip(int index) => switch (index) {
        0 => Icons.link_off_rounded,
        1 => Icons.mark_email_read_outlined,
        2 => Icons.lock_outline_rounded,
        _ => Icons.report_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ScamShieldTopBar(
        title: 'Safety Tips',
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.emergencyGuidance),
            child: Text(
              'Emergency',
              style: AppTypography.caption.copyWith(
                color: AppColors.dangerRed,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          final tips = _viewModel.tips;
          return ListView.separated(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            itemCount: tips.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final tip = tips[index];
              final expanded = _viewModel.expandedTipIndex == index;
              return InkWell(
                onTap: () => _viewModel.toggleTip(index),
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusLarge),
                    border: Border.all(
                      color: expanded ? AppColors.primary : AppColors.divider,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor:
                                AppColors.lightSkyBlue.withValues(alpha: 0.4),
                            child: Icon(
                              _iconForTip(index),
                              color: AppColors.primary,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              tip.title,
                              style: AppTypography.bodyLarge.copyWith(
                                color: AppColors.primaryDark,
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Icon(
                            expanded
                                ? Icons.keyboard_arrow_down_rounded
                                : Icons.chevron_right_rounded,
                            color: AppColors.textMuted,
                          ),
                        ],
                      ),
                      if (expanded) ...[
                        const SizedBox(height: 10),
                        Text(
                          tip.description,
                          style: AppTypography.bodyMedium.copyWith(
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
