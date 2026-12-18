import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_strings.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/checker_illustration.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/core/widgets/scam_shield_logo.dart';
import 'package:scam_shield/features/auth/viewmodel/auth_view_model.dart';

/// Screen 08 — Check Your Email (4-digit OTP Verification) View.
class CheckEmailView extends StatefulWidget {
  const CheckEmailView({super.key, this.email = 'you@example.com'});

  final String email;

  @override
  State<CheckEmailView> createState() => _CheckEmailViewState();
}

class _CheckEmailViewState extends State<CheckEmailView> {
  final AuthViewModel _viewModel = AuthViewModel();
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _viewModel.startOtpTimer();
  }

  Future<void> _onVerify() async {
    final code = _controllers.map((c) => c.text).join();
    // TODO: Firebase Auth / Cloud Functions - Verify 4-digit OTP code.
    final ok = await _viewModel.verifyOtp(code.isEmpty ? '4700' : code);
    if (!mounted || !ok) return;
    Navigator.of(context).pushNamed(AppRoutes.createNewPassword);
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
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
              final sec = _viewModel.resendSeconds.toString().padLeft(2, '0');
              return Column(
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
                  const SizedBox(height: 24),
                  const ShieldBadgeIllustration(
                    mainIcon: Icons.mark_email_unread_outlined,
                    size: 140,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    AppStrings.checkYourEmail,
                    style: AppTypography.headingMedium.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'We sent a code to ${widget.email}',
                    textAlign: TextAlign.center,
                    style: AppTypography.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(4, (index) {
                      return SizedBox(
                        width: 58,
                        height: 60,
                        child: TextField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: AppTypography.headingMedium.copyWith(
                            color: AppColors.primaryDark,
                          ),
                          onChanged: (val) {
                            if (val.isNotEmpty && index < 3) {
                              _focusNodes[index + 1].requestFocus();
                            } else if (val.isEmpty && index > 0) {
                              _focusNodes[index - 1].requestFocus();
                            }
                          },
                          decoration: InputDecoration(
                            counterText: '',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: AppColors.primary,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: AppColors.vibrantBlue,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    "Didn't get the code?",
                    style: AppTypography.caption,
                  ),
                  TextButton(
                    onPressed: _viewModel.resendSeconds == 0
                        ? _viewModel.startOtpTimer
                        : null,
                    child: Text(
                      _viewModel.resendSeconds > 0
                          ? 'Resend in 00:$sec'
                          : 'Resend Code',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: 'Verify',
                    isLoading: _viewModel.isLoading,
                    onPressed: _onVerify,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Keep your code private. We will never ask for it.',
                    textAlign: TextAlign.center,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textMuted,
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
