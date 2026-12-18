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

/// Screen 09 — Create New Password View.
class CreateNewPasswordView extends StatefulWidget {
  const CreateNewPasswordView({super.key});

  @override
  State<CreateNewPasswordView> createState() => _CreateNewPasswordViewState();
}

class _CreateNewPasswordViewState extends State<CreateNewPasswordView> {
  final AuthViewModel _viewModel = AuthViewModel();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  Future<void> _onResetPassword() async {
    // TODO: Firebase Auth - Confirm new password reset.
    final ok = await _viewModel.submitNewPassword(
      password: _passwordController.text,
      confirmPassword: _confirmController.text,
    );
    if (!mounted || !ok) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.passwordResetSuccess);
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: ListenableBuilder(
            listenable: _viewModel,
            builder: (context, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const Expanded(
                        child: Center(child: ScamShieldHeaderLogo()),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppStrings.createNewPassword,
                    style: AppTypography.headingMedium.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Create a strong password to keep your account secure.',
                    style: AppTypography.bodyMedium,
                  ),
                  const SizedBox(height: 22),
                  AppTextField(
                    label: 'New Password',
                    hintText: 'Enter new password',
                    controller: _passwordController,
                    prefixIcon: Icons.lock_outline_rounded,
                    isPassword: true,
                    fillColor: AppColors.lightSkyBlue.withValues(alpha: 0.3),
                    borderColor: AppColors.softBlue,
                    onChanged: _viewModel.updateNewPassword,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    label: 'Confirm Password',
                    hintText: 'Re-enter new password',
                    controller: _confirmController,
                    prefixIcon: Icons.lock_outline_rounded,
                    isPassword: true,
                    fillColor: AppColors.lightSkyBlue.withValues(alpha: 0.3),
                    borderColor: AppColors.softBlue,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Your password must include:',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _RuleRow(
                    met: _viewModel.hasMinLength,
                    text: 'At least 8 characters',
                  ),
                  _RuleRow(
                    met: _viewModel.hasNumberOrSymbol,
                    text: 'Include a number or symbol',
                  ),
                  _RuleRow(
                    met: _viewModel.hasMixedCase,
                    text: 'Mix uppercase & lowercase letters',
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
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: 'Reset Password',
                    isLoading: _viewModel.isLoading,
                    onPressed: _onResetPassword,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Having trouble? ',
                        style: AppTypography.caption,
                      ),
                      GestureDetector(
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.helpSupport),
                        child: Text(
                          'Contact Support',
                          style: AppTypography.caption.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.met, required this.text});

  final bool met;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 18,
            color: met ? AppColors.primary : AppColors.coolGray,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppTypography.bodyMedium.copyWith(
              fontSize: 13,
              color: met ? AppColors.primaryDark : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
