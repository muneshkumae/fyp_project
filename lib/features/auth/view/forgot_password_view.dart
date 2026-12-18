import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_strings.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/core/widgets/scam_shield_logo.dart';
import 'package:scam_shield/features/auth/viewmodel/auth_view_model.dart';

/// Screen 07 — Forgot Password View.
class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final AuthViewModel _viewModel = AuthViewModel();
  final TextEditingController _emailController = TextEditingController();

  Future<void> _onSendReset() async {
    // TODO: Firebase Auth - Trigger password reset email / verification code.
    await _viewModel.sendResetLink(_emailController.text.trim());
    if (!mounted) return;
    Navigator.of(context).pushNamed(
      AppRoutes.checkEmail,
      arguments: _emailController.text.trim().isEmpty
          ? 'you@example.com'
          : _emailController.text.trim(),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: ListenableBuilder(
            listenable: _viewModel,
            builder: (context, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 12),
                  const Center(child: ScamShieldHeaderLogo()),
                  const SizedBox(height: 44),
                  Text(
                    AppStrings.forgotPasswordTitle,
                    style: AppTypography.headingLarge.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    AppStrings.forgotPasswordSubtitle,
                    style: AppTypography.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  AppTextField(
                    hintText: 'You@example.com',
                    controller: _emailController,
                    prefixIcon: Icons.mark_email_read_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 20),
                  PrimaryButton(
                    label: 'Send Reset Link',
                    isLoading: _viewModel.isLoading,
                    onPressed: _onSendReset,
                  ),
                  const SizedBox(height: 20),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(
                      Icons.chevron_left_rounded,
                      color: AppColors.primary,
                    ),
                    label: Text(
                      'Back to Login',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
