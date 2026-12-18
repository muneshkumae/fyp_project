import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/profile/viewmodel/profile_view_model.dart';

/// Screen 37 — Change Password View.
class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final ProfileViewModel _viewModel = ProfileViewModel();
  final TextEditingController _currentController = TextEditingController();
  final TextEditingController _newController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  Future<void> _onUpdate() async {
    // TODO: Firebase Auth - Reauthenticate & update password.
    final ok = await _viewModel.changePassword(
      currentPassword: _currentController.text,
      newPassword: _newController.text,
      confirmPassword: _confirmController.text,
    );
    if (!mounted || !ok) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Password updated successfully.')),
    );
    Navigator.of(context).maybePop();
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const ScamShieldTopBar(title: 'Change Password'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Create New Password',
                  textAlign: TextAlign.center,
                  style: AppTypography.headingMedium.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Enter your current password and choose a strong new password.',
                  textAlign: TextAlign.center,
                  style: AppTypography.caption,
                ),
                const SizedBox(height: 24),
                AppTextField(
                  label: 'Current Password',
                  hintText: '••••••••',
                  controller: _currentController,
                  isPassword: true,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  label: 'New Password',
                  hintText: '••••••••',
                  controller: _newController,
                  isPassword: true,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  label: 'Confirm New Password',
                  hintText: '••••••••',
                  controller: _confirmController,
                  isPassword: true,
                ),
                const SizedBox(height: 8),
                Text(
                  _viewModel.errorMessage ??
                      'Password must be at least 8 characters.',
                  style: AppTypography.caption.copyWith(
                    color: _viewModel.errorMessage != null
                        ? AppColors.error
                        : AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 24),
                PrimaryButton(
                  label: 'Update Password',
                  backgroundColor: AppColors.vibrantBlue,
                  isLoading: _viewModel.isLoading,
                  onPressed: _onUpdate,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
