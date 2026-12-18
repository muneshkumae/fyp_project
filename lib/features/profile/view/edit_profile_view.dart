import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/widgets/app_text_field.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/profile/viewmodel/profile_view_model.dart';

/// Screen 33 — Edit Profile View.
class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final ProfileViewModel _viewModel = ProfileViewModel();
  final TextEditingController _nameController =
      TextEditingController(text: 'Your Name');
  final TextEditingController _emailController =
      TextEditingController(text: 'you@example.com');
  final TextEditingController _phoneController =
      TextEditingController(text: '+1 (555) 123-4567');
  final TextEditingController _dobController =
      TextEditingController(text: '1 Jan 2000');
  String _selectedGender = 'Female';

  Future<void> _onSave() async {
    // TODO: Firebase Firestore & Storage - Save edited profile & avatar URL.
    await _viewModel.updateProfile(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      dob: _dobController.text.trim(),
      gender: _selectedGender,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile changes saved.')),
    );
    Navigator.of(context).maybePop();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const ScamShieldTopBar(title: 'Edit Profile'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Column(
              children: [
                Stack(
                  children: [
                    const CircleAvatar(
                      radius: 44,
                      backgroundColor: AppColors.paleBlueGray,
                      child: Icon(
                        Icons.person_outline_rounded,
                        size: 50,
                        color: AppColors.slateGray,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: AppColors.vibrantBlue,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(
                            Icons.camera_alt_outlined,
                            size: 16,
                            color: AppColors.white,
                          ),
                          onPressed: () {
                            // TODO: Image Picker + Firebase Storage upload.
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text('Profile Photo', style: AppTypography.caption),
                const SizedBox(height: 18),
                AppTextField(
                  label: 'Full Name',
                  hintText: 'Your Name',
                  controller: _nameController,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  label: 'Email Address',
                  hintText: 'you@example.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  label: 'Phone Number',
                  hintText: '+1 (555) 123-4567',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  label: 'Date of Birth',
                  hintText: '1 Jan 2000',
                  controller: _dobController,
                  suffixIcon: const Icon(
                    Icons.calendar_today_outlined,
                    size: 18,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Gender',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.darkSlate,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  initialValue: _selectedGender,
                  decoration: InputDecoration(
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
                  items: const ['Female', 'Male', 'Prefer not to say']
                      .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedGender = val);
                  },
                ),
                const SizedBox(height: 22),
                PrimaryButton(
                  label: 'Save Changes',
                  backgroundColor: AppColors.vibrantBlue,
                  isLoading: _viewModel.isLoading,
                  onPressed: _onSave,
                ),
                const SizedBox(height: 10),
                PrimaryButton(
                  label: 'Cancel',
                  isOutlined: true,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
