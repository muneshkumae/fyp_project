import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';
import 'package:scam_shield/features/scan/viewmodel/scan_view_model.dart';

/// Screen 13 — Check Link Tab View.
class CheckLinkView extends StatefulWidget {
  const CheckLinkView({super.key});

  @override
  State<CheckLinkView> createState() => _CheckLinkViewState();
}

class _CheckLinkViewState extends State<CheckLinkView> {
  final ScanViewModel _viewModel = ScanViewModel();
  final TextEditingController _controller = TextEditingController();

  Future<void> _onScan() async {
    // TODO: Firebase - Calls phishing URL analyzer & logs result to Firestore.
    final result = await _viewModel.runScan(
      type: ScanType.link,
      input: _controller.text,
    );
    if (!mounted || result == null) return;
    Navigator.of(context).pushNamed(AppRoutes.scanResult, arguments: result);
  }

  @override
  void dispose() {
    _controller.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(showBrandHeader: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Check Link',
                  style: AppTypography.titleMedium.copyWith(
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.lightSkyBlue.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Is This Link Safe?',
                              style: AppTypography.bodyLarge.copyWith(
                                color: AppColors.primaryDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Paste the URL and check if it is phishing, malware, or a fake website.',
                              style: AppTypography.caption,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      const CircleAvatar(
                        radius: 26,
                        backgroundColor: AppColors.white,
                        child: Icon(
                          Icons.add_link_rounded,
                          color: AppColors.primary,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                AppTextField(
                  hintText: 'Paste your link here...',
                  controller: _controller,
                  prefixIcon: Icons.link_rounded,
                  keyboardType: TextInputType.url,
                  maxLength: 500,
                ),
                if (_viewModel.errorMessage != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    _viewModel.errorMessage!,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                PrimaryButton(
                  label: 'Scan Link',
                  icon: Icons.security_rounded,
                  backgroundColor: AppColors.vibrantBlue,
                  isLoading: _viewModel.isLoading,
                  onPressed: _onScan,
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.lightSkyBlue.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Example',
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'https://login-secure-update.com/verify',
                          style: AppTypography.caption.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.indigoBlue.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.verified_user_outlined,
                            color: AppColors.indigoBlue,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Quick Tips',
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '• Avoid clicking on unknown links\n'
                        '• Look for misspellings in web addresses\n'
                        '• Check for HTTPS and a secure padlock',
                        style: AppTypography.caption,
                      ),
                    ],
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
