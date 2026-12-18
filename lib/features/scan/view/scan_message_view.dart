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

/// Screen 12 — Scan Message Tab View.
class ScanMessageView extends StatefulWidget {
  const ScanMessageView({super.key});

  @override
  State<ScanMessageView> createState() => _ScanMessageViewState();
}

class _ScanMessageViewState extends State<ScanMessageView> {
  final ScanViewModel _viewModel = ScanViewModel();
  final TextEditingController _controller = TextEditingController();

  Future<void> _onScan() async {
    // TODO: Firebase - Calls scam message detection & logs to Firestore.
    final result = await _viewModel.runScan(
      type: ScanType.message,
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
      appBar: const ScamShieldTopBar(title: 'Scan Message', showBack: false),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Check if your\nmessage is safe',
                            style: AppTypography.headingMedium.copyWith(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Paste the message you received and scan it for phishing links or suspicious text.',
                            style: AppTypography.caption,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 78,
                      height: 78,
                      decoration: BoxDecoration(
                        color: AppColors.lightSkyBlue.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.mark_chat_read_rounded,
                        color: AppColors.primary,
                        size: 42,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                AppTextField(
                  hintText: 'Paste your message here...',
                  controller: _controller,
                  maxLines: 5,
                  maxLength: 1000,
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
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Scan Message',
                  icon: Icons.document_scanner_outlined,
                  backgroundColor: AppColors.vibrantBlue,
                  isLoading: _viewModel.isLoading,
                  onPressed: _onScan,
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.lightSkyBlue.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.lightbulb_outline_rounded,
                            color: AppColors.primary,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Example',
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.paleBlueGray.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '"You have won a new iPhone! Click here to claim now: https://bit.ly/fake123"',
                          style: AppTypography.caption.copyWith(
                            color: AppColors.darkSlate,
                          ),
                        ),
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
