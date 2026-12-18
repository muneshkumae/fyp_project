import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/status_badge.dart';
import 'package:scam_shield/features/activity/viewmodel/activity_view_model.dart';

/// Screen 29 — Saved Reports View.
class SavedReportsView extends StatefulWidget {
  const SavedReportsView({super.key});

  @override
  State<SavedReportsView> createState() => _SavedReportsViewState();
}

class _SavedReportsViewState extends State<SavedReportsView> {
  final ActivityViewModel _viewModel = ActivityViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.loadSavedReports();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ScamShieldTopBar(
        title: 'Saved Reports',
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.more_horiz_rounded,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            final items = _viewModel.filteredSavedReports;
            return Column(
              children: [
                AppTextField(
                  hintText: 'Search reports...',
                  prefixIcon: Icons.search_rounded,
                  suffixIcon: const Icon(
                    Icons.tune_rounded,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                  onChanged: _viewModel.setSearchQuery,
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return InkWell(
                        onTap: () => Navigator.of(context).pushNamed(
                          item.status == RiskStatus.safe
                              ? AppRoutes.scanHistoryDetails
                              : AppRoutes.detectionDetails,
                          arguments: item,
                        ),
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusLarge),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(
                              AppConstants.radiusLarge,
                            ),
                            border: Border.all(color: AppColors.divider),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: item.status == RiskStatus.safe
                                    ? AppColors.warningAmber
                                        .withValues(alpha: 0.16)
                                    : AppColors.lightSkyBlue
                                        .withValues(alpha: 0.4),
                                child: Icon(
                                  Icons.description_outlined,
                                  color: item.status == RiskStatus.safe
                                      ? AppColors.warningAmber
                                      : AppColors.primary,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      style: AppTypography.bodyMedium.copyWith(
                                        color: AppColors.primaryDark,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      item.timestamp,
                                      style: AppTypography.caption,
                                    ),
                                  ],
                                ),
                              ),
                              StatusBadge(status: item.status),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
