import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/profile/viewmodel/profile_view_model.dart';

/// Screen 35 — Language Selection View.
class LanguageSelectionView extends StatefulWidget {
  const LanguageSelectionView({super.key});

  @override
  State<LanguageSelectionView> createState() => _LanguageSelectionViewState();
}

class _LanguageSelectionViewState extends State<LanguageSelectionView> {
  final ProfileViewModel _viewModel = ProfileViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const ScamShieldTopBar(title: 'Language Selection'),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Choose Your Language',
                  textAlign: TextAlign.center,
                  style: AppTypography.headingMedium.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Select your preferred language',
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium,
                ),
                const SizedBox(height: 24),
                ...ProfileViewModel.languages.map((lang) {
                  final selected = _viewModel.selectedLanguage == lang;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusMedium,
                      ),
                      border: Border.all(
                        color:
                            selected ? AppColors.vibrantBlue : AppColors.divider,
                        width: selected ? 1.8 : 1,
                      ),
                    ),
                    child: ListTile(
                      title: Text(
                        lang,
                        style: AppTypography.bodyLarge.copyWith(
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w400,
                          color: selected
                              ? AppColors.primaryDark
                              : AppColors.textSecondary,
                        ),
                      ),
                      trailing: Icon(
                        selected
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: selected
                            ? AppColors.vibrantBlue
                            : AppColors.coolGray,
                      ),
                      onTap: () => _viewModel.setLanguage(lang),
                    ),
                  );
                }),
                const Spacer(),
                PrimaryButton(
                  label: 'Save',
                  backgroundColor: AppColors.vibrantBlue,
                  onPressed: () {
                    // TODO: Firebase Firestore - Save selected language preference.
                    Navigator.of(context).maybePop();
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
