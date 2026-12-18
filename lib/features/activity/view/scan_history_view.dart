import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/status_badge.dart';
import 'package:scam_shield/features/activity/viewmodel/activity_view_model.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Screen 27 — Scan History View with Search.
class ScanHistoryView extends StatefulWidget {
  const ScanHistoryView({super.key});

  @override
  State<ScanHistoryView> createState() => _ScanHistoryViewState();
}

class _ScanHistoryViewState extends State<ScanHistoryView> {
  final ActivityViewModel _viewModel = ActivityViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.loadActivities();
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
      appBar: const ScamShieldTopBar(title: 'Scan History'),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            final items = _viewModel.filteredActivities;
            return Column(
              children: [
                AppTextField(
                  hintText: 'Search scans...',
                  prefixIcon: Icons.search_rounded,
                  onChanged: _viewModel.setSearchQuery,
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final ScanRecordModel item = items[index];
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
                                backgroundColor:
                                    AppColors.lightSkyBlue.withValues(alpha: 0.4),
                                child: const Icon(
                                  Icons.qr_code_scanner_rounded,
                                  color: AppColors.primary,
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
