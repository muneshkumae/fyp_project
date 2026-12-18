import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/checker_illustration.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/report/viewmodel/report_view_model.dart';

/// Screen 25 — Fraud Report View.
class FraudReportView extends StatefulWidget {
  const FraudReportView({super.key});

  @override
  State<FraudReportView> createState() => _FraudReportViewState();
}

class _FraudReportViewState extends State<FraudReportView> {
  final ReportViewModel _viewModel = ReportViewModel();
  final TextEditingController _detailsController = TextEditingController();

  Future<void> _onSubmit() async {
    // TODO: Firebase Firestore & Storage - Submit fraud report & evidence image.
    final ok = await _viewModel.submitReport(_detailsController.text);
    if (!mounted || !ok) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fraud report submitted successfully.')),
    );
    Navigator.of(context).maybePop();
  }

  @override
  void dispose() {
    _detailsController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const ScamShieldTopBar(title: 'Fraud Report'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: ShieldBadgeIllustration(
                    mainIcon: Icons.description_outlined,
                    badgeIcon: Icons.warning_amber_rounded,
                    badgeColor: AppColors.vibrantBlue,
                    primaryColor: AppColors.vibrantBlue,
                    size: 132,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Report a Fraud',
                  textAlign: TextAlign.center,
                  style: AppTypography.headingMedium.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Help keep others safe by reporting suspicious activity.',
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium,
                ),
                const SizedBox(height: 22),
                DropdownButtonFormField<String>(
                  initialValue: _viewModel.selectedCategory,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.category_outlined,
                      color: AppColors.textMuted,
                    ),
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusMedium),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusMedium),
                      borderSide: const BorderSide(color: AppColors.divider),
                    ),
                  ),
                  items: ReportViewModel.categories
                      .map(
                        (cat) => DropdownMenuItem(
                          value: cat,
                          child: Text('Type: $cat'),
                        ),
                      )
                      .toList(),
                  onChanged: (val) {
                    if (val != null) _viewModel.setCategory(val);
                  },
                ),
                const SizedBox(height: 14),
                AppTextField(
                  hintText: 'Enter details here...',
                  controller: _detailsController,
                  maxLines: 4,
                ),
                const SizedBox(height: 14),
                InkWell(
                  onTap: _viewModel.attachMockScreenshot,
                  borderRadius:
                      BorderRadius.circular(AppConstants.radiusMedium),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusMedium,
                      ),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.image_outlined,
                          color: AppColors.textMuted,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _viewModel.screenshotName ??
                                'Add Screenshot (optional)',
                            style: AppTypography.bodyMedium.copyWith(
                              color: _viewModel.screenshotName != null
                                  ? AppColors.primaryDark
                                  : AppColors.textHint,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.attach_file_rounded,
                          color: AppColors.textMuted,
                        ),
                      ],
                    ),
                  ),
                ),
                if (_viewModel.errorMessage != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _viewModel.errorMessage!,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                PrimaryButton(
                  label: 'Submit Report',
                  backgroundColor: AppColors.vibrantBlue,
                  isLoading: _viewModel.isLoading,
                  onPressed: _onSubmit,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
