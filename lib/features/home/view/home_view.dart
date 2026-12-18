import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_strings.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/features/home/model/home_feature_model.dart';
import 'package:scam_shield/features/home/viewmodel/home_view_model.dart';

/// Screen 11 — ScamShield Home Dashboard.
class HomeView extends StatefulWidget {
  const HomeView({super.key, this.onSwitchTab});

  final ValueChanged<int>? onSwitchTab;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeViewModel _viewModel = HomeViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: Firebase - Load recent scam stats / alerts summary from Firestore.
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(showBrandHeader: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.lightSkyBlue, AppColors.softBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.thinkBeforeYouClick,
                          style: AppTypography.titleMedium.copyWith(
                            color: AppColors.primaryDark,
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          AppStrings.heroSubtitle,
                          style: AppTypography.caption.copyWith(
                            color: AppColors.darkSlate,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton.icon(
                          onPressed: () {
                            if (widget.onSwitchTab != null) {
                              widget.onSwitchTab!(2);
                            } else {
                              Navigator.of(context)
                                  .pushNamed(AppRoutes.linkChecker);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.vibrantBlue,
                            foregroundColor: AppColors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          icon: const Text(
                            'Scan a Link now',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          label:
                              const Icon(Icons.arrow_forward_rounded, size: 16),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 78,
                    height: 92,
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.phonelink_lock_rounded,
                      size: 46,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
              children: _viewModel.quickCheckers
                  .map(
                    (item) => _FeatureGridCard(
                      item: item,
                      onTap: () =>
                          Navigator.of(context).pushNamed(item.route),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 14),
            _QuickActionTile(
              icon: Icons.history_rounded,
              iconColor: AppColors.primary,
              backgroundColor: AppColors.lightSkyBlue.withValues(alpha: 0.3),
              title: 'Recent Activity',
              subtitle: 'View your last scans and scam checks',
              onTap: () {
                if (widget.onSwitchTab != null) {
                  widget.onSwitchTab!(3);
                } else {
                  Navigator.of(context).pushNamed(AppRoutes.scanHistory);
                }
              },
            ),
            const SizedBox(height: 10),
            _QuickActionTile(
              icon: Icons.verified_user_outlined,
              iconColor: AppColors.indigoBlue,
              backgroundColor: AppColors.indigoBlue.withValues(alpha: 0.1),
              title: 'Safety Tips',
              subtitle: 'Learn how to stay safe from scams',
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.safetyTips),
            ),
            const SizedBox(height: 10),
            _QuickActionTile(
              icon: Icons.report_problem_outlined,
              iconColor: AppColors.dangerRed,
              backgroundColor: AppColors.dangerRed.withValues(alpha: 0.08),
              title: 'Report a Fraud',
              subtitle: 'Submit suspicious links, calls, or messages',
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.fraudReport),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureGridCard extends StatelessWidget {
  const _FeatureGridCard({
    required this.item,
    required this.onTap,
  });

  final HomeFeatureModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          border: Border.all(color: AppColors.divider.withValues(alpha: 0.7)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: item.iconColor.withValues(alpha: 0.14),
                  child: Icon(item.icon, color: item.iconColor, size: 20),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textMuted,
                  size: 20,
                ),
              ],
            ),
            const Spacer(),
            Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              item.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.caption.copyWith(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          border: Border.all(color: AppColors.divider.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.white,
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.bodyLarge.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTypography.caption.copyWith(fontSize: 11),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
