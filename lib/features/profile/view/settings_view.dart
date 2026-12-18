import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/profile/viewmodel/profile_view_model.dart';

/// Screen 34 — Settings View.
class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final ProfileViewModel _viewModel = ProfileViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(title: 'Settings'),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionLabel('General'),
                _SettingsCard(
                  children: [
                    SwitchListTile(
                      secondary: const _SettingIcon(
                        icon: Icons.notifications_none_rounded,
                        color: AppColors.brightBlue,
                      ),
                      title: const Text('Notifications'),
                      value: _viewModel.notificationsEnabled,
                      activeThumbColor: AppColors.white,
                      activeTrackColor: AppColors.successGreen,
                      onChanged: _viewModel.toggleNotifications,
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const _SettingIcon(
                        icon: Icons.dark_mode_outlined,
                        color: AppColors.indigoBlue,
                      ),
                      title: const Text('Dark Mode'),
                      value: _viewModel.darkModeEnabled,
                      activeThumbColor: AppColors.white,
                      activeTrackColor: AppColors.primary,
                      onChanged: _viewModel.toggleDarkMode,
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const _SettingIcon(
                        icon: Icons.radar_rounded,
                        color: AppColors.vibrantBlue,
                      ),
                      title: const Text('Auto-Scan'),
                      value: _viewModel.autoScanEnabled,
                      activeThumbColor: AppColors.white,
                      activeTrackColor: AppColors.vibrantBlue,
                      onChanged: _viewModel.toggleAutoScan,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const _SectionLabel('Security'),
                _SettingsCard(
                  children: [
                    ListTile(
                      leading: const _SettingIcon(
                        icon: Icons.language_rounded,
                        color: AppColors.warningAmber,
                      ),
                      title: const Text('Language'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _viewModel.selectedLanguage,
                            style: AppTypography.caption,
                          ),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.language),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const _SettingIcon(
                        icon: Icons.lock_outline_rounded,
                        color: AppColors.indigoBlue,
                      ),
                      title: const Text('Change Password'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.changePassword),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const _SectionLabel('App'),
                _SettingsCard(
                  children: [
                    ListTile(
                      leading: const _SettingIcon(
                        icon: Icons.privacy_tip_outlined,
                        color: AppColors.successGreen,
                      ),
                      title: const Text('Privacy Policy'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.about),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const _SettingIcon(
                        icon: Icons.delete_sweep_outlined,
                        color: AppColors.slateGray,
                      ),
                      title: const Text('Clear History'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        // TODO: Firebase Firestore - Clear scan_history collection.
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Scan history cleared.')),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    const ListTile(
                      leading: _SettingIcon(
                        icon: Icons.info_outline_rounded,
                        color: AppColors.neutralGray,
                      ),
                      title: Text('App Version'),
                      trailing: Text('1.0.0', style: AppTypography.caption),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: 'Log Out',
                  isOutlined: true,
                  backgroundColor: AppColors.dangerRed,
                  onPressed: () async {
                    // TODO: Firebase Auth - Sign out user.
                    await _viewModel.logout();
                    if (!context.mounted) return;
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.login,
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        label,
        style: AppTypography.caption.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(children: children),
    );
  }
}

class _SettingIcon extends StatelessWidget {
  const _SettingIcon({required this.icon, required this.color});
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: color.withValues(alpha: 0.14),
      child: Icon(icon, color: color, size: 18),
    );
  }
}
