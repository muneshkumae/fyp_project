import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/status_badge.dart';
import 'package:scam_shield/features/activity/viewmodel/activity_view_model.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Screens 15-19 — Recent Activity with All / Messages / Links / Phone / Email filters.
class RecentActivityView extends StatefulWidget {
  const RecentActivityView({super.key});

  @override
  State<RecentActivityView> createState() => _RecentActivityViewState();
}

class _RecentActivityViewState extends State<RecentActivityView> {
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

  IconData _iconForType(ScanType type) => switch (type) {
        ScanType.message => Icons.sms_outlined,
        ScanType.link => Icons.link_rounded,
        ScanType.phone => Icons.phone_outlined,
        ScanType.email => Icons.email_outlined,
        ScanType.file => Icons.insert_drive_file_outlined,
        ScanType.qr => Icons.qr_code_rounded,
        ScanType.report => Icons.report_outlined,
      };

  Color _colorForStatus(RiskStatus status) => switch (status) {
        RiskStatus.safe => AppColors.successGreen,
        RiskStatus.warning => AppColors.warningAmber,
        RiskStatus.highRisk || RiskStatus.fraud => AppColors.brightBlue,
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ScamShieldTopBar(
        title: 'Recent Activity',
        showBack: false,
        actions: [
          IconButton(
            onPressed: _viewModel.clearAllHistory,
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: AppColors.primaryDark,
            ),
            tooltip: 'Clear history',
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          final items = _viewModel.filteredActivities;
          return Column(
            children: [
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium,
                  ),
                  children: [
                    _FilterChipPill(
                      label: 'All',
                      selected:
                          _viewModel.selectedFilter == ActivityFilter.all,
                      onTap: () => _viewModel.setFilter(ActivityFilter.all),
                    ),
                    _FilterChipPill(
                      label: 'Messages',
                      selected:
                          _viewModel.selectedFilter == ActivityFilter.messages,
                      onTap: () =>
                          _viewModel.setFilter(ActivityFilter.messages),
                    ),
                    _FilterChipPill(
                      label: 'Links',
                      selected:
                          _viewModel.selectedFilter == ActivityFilter.links,
                      onTap: () => _viewModel.setFilter(ActivityFilter.links),
                    ),
                    _FilterChipPill(
                      label: 'Phone',
                      selected:
                          _viewModel.selectedFilter == ActivityFilter.phone,
                      onTap: () => _viewModel.setFilter(ActivityFilter.phone),
                    ),
                    _FilterChipPill(
                      label: 'Email',
                      selected:
                          _viewModel.selectedFilter == ActivityFilter.email,
                      onTap: () => _viewModel.setFilter(ActivityFilter.email),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: _viewModel.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : items.isEmpty
                        ? const Center(
                            child: Text(
                              'No activity found.',
                              style: AppTypography.bodyMedium,
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(
                              AppConstants.paddingMedium,
                            ),
                            itemCount: items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final item = items[index];
                              final iconColor = _colorForStatus(item.status);
                              return InkWell(
                                onTap: () => Navigator.of(context).pushNamed(
                                  item.status == RiskStatus.safe
                                      ? AppRoutes.scanHistoryDetails
                                      : AppRoutes.detectionDetails,
                                  arguments: item,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppConstants.radiusLarge,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(
                                      AppConstants.radiusLarge,
                                    ),
                                    border: Border.all(
                                      color: AppColors.divider
                                          .withValues(alpha: 0.7),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 20,
                                        backgroundColor:
                                            iconColor.withValues(alpha: 0.14),
                                        child: Icon(
                                          _iconForType(item.type),
                                          color: iconColor,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    item.title,
                                                    style: AppTypography
                                                        .bodyMedium
                                                        .copyWith(
                                                      color:
                                                          AppColors.primaryDark,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                ),
                                                StatusBadge(
                                                  status: item.status,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              item.contentPreview,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppTypography.caption,
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              item.timestamp,
                                              style: AppTypography.caption
                                                  .copyWith(fontSize: 10),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      const Icon(
                                        Icons.chevron_right_rounded,
                                        color: AppColors.textMuted,
                                      ),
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
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: AppColors.vibrantBlue,
        backgroundColor: AppColors.white,
        labelStyle: AppTypography.caption.copyWith(
          color: selected ? AppColors.white : AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide(
          color: selected ? AppColors.vibrantBlue : AppColors.divider,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
