import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/checker_illustration.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/scan/model/checker_screen_config.dart';
import 'package:scam_shield/features/scan/viewmodel/scan_view_model.dart';

/// Reusable Checker View covering Screens 21, 22, 23, and 24.
class DedicatedCheckerView extends StatefulWidget {
  const DedicatedCheckerView({super.key, required this.config});

  final CheckerScreenConfig config;

  @override
  State<DedicatedCheckerView> createState() => _DedicatedCheckerViewState();
}

class _DedicatedCheckerViewState extends State<DedicatedCheckerView> {
  final ScanViewModel _viewModel = ScanViewModel();
  final TextEditingController _controller = TextEditingController();

  Future<void> _onCheck() async {
    // TODO: Firebase - Sends input to Cloud Function / Firestore scam check.
    final result = await _viewModel.runScan(
      type: widget.config.scanType,
      input: _controller.text,
    );
    if (!mounted || result == null) return;
    Navigator.of(context)
        .pushNamed(AppRoutes.detectionDetails, arguments: result);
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
      backgroundColor: AppColors.white,
      appBar: ScamShieldTopBar(title: widget.config.appBarTitle),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Column(
              children: [
                const SizedBox(height: 16),
                ShieldBadgeIllustration(
                  mainIcon: widget.config.icon,
                  badgeIcon: Icons.verified_user_rounded,
                  badgeColor: AppColors.vibrantBlue,
                  primaryColor: AppColors.vibrantBlue,
                  size: 144,
                ),
                const SizedBox(height: 28),
                Text(
                  widget.config.heading,
                  textAlign: TextAlign.center,
                  style: AppTypography.headingMedium.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.config.subtitle,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium,
                ),
                const SizedBox(height: 24),
                AppTextField(
                  hintText: widget.config.inputHint,
                  controller: _controller,
                  prefixIcon: widget.config.inputIcon,
                  keyboardType: widget.config.keyboardType,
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
                const SizedBox(height: 18),
                PrimaryButton(
                  label: 'Check',
                  backgroundColor: AppColors.vibrantBlue,
                  isLoading: _viewModel.isLoading,
                  onPressed: _onCheck,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
