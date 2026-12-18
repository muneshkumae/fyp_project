import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_constants.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/app_top_bar.dart';
import 'package:scam_shield/core/widgets/primary_button.dart';
import 'package:scam_shield/features/profile/viewmodel/profile_view_model.dart';

/// Screen 20 — Profile Tab View (in Bottom Navigation Shell).
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final ProfileViewModel _viewModel = ProfileViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.loadProfile();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _onLogout() async {
    // TODO: Firebase Auth - Sign out current user.
    await _viewModel.logout();
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ScamShieldTopBar(
        title: 'Profile',
        showBack: false,
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.settings),
            icon: const Icon(
              Icons.settings_outlined,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          final user = _viewModel.user;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              children: [
                InkWell(
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.userProfile),
                  borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusLarge),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.paleBlueGray,
                          child: Icon(
                            Icons.person_outline_rounded,
                            size: 32,
                            color: AppColors.slateGray,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.name,
                                style: AppTypography.titleMedium.copyWith(
                                  color: AppColors.primaryDark,
                                ),
                              ),
                              Text(
                                user.email,
                                style: AppTypography.caption,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.textMuted,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.lightSkyBlue.withValues(alpha: 0.3),
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusLarge),
                  ),
                  child: const Row(
                    children: [
                      Expanded(
                        child: _StatColumn(
                          icon: Icons.qr_code_scanner_rounded,
                          value: '15',
                          label: 'Scans',
                        ),
                      ),
                      Expanded(
                        child: _StatColumn(
                          icon: Icons.link_rounded,
                          value: '4',
                          label: 'Scams Found',
                        ),
                      ),
                      Expanded(
                        child: _StatColumn(
                          icon: Icons.verified_user_outlined,
                          value: '8',
                          label: 'Alerts',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusLarge),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    children: [
                      _MenuRow(
                        icon: Icons.person_outline_rounded,
                        title: 'Edit Profile',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.editProfile),
                      ),
                      const Divider(height: 1),
                      _MenuRow(
                        icon: Icons.language_rounded,
                        title: 'Language',
                        trailingText: _viewModel.selectedLanguage,
                        onTap: () =>
                            Navigator.of(context).pushNamed(AppRoutes.language),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        secondary: const Icon(
                          Icons.notifications_none_rounded,
                          color: AppColors.primaryDark,
                        ),
                        title: Text(
                          'Notifications',
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        value: _viewModel.notificationsEnabled,
                        activeThumbColor: AppColors.white,
                        activeTrackColor: AppColors.primary,
                        onChanged: _viewModel.toggleNotifications,
                      ),
                      const Divider(height: 1),
                      _MenuRow(
                        icon: Icons.lock_outline_rounded,
                        title: 'Change Password',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.changePassword),
                      ),
                      const Divider(height: 1),
                      _MenuRow(
                        icon: Icons.help_outline_rounded,
                        title: 'Help & Support',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.helpSupport),
                      ),
                      const Divider(height: 1),
                      _MenuRow(
                        icon: Icons.info_outline_rounded,
                        title: 'About',
                        onTap: () =>
                            Navigator.of(context).pushNamed(AppRoutes.about),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: 'Log Out',
                  isOutlined: true,
                  icon: Icons.logout_rounded,
                  backgroundColor: AppColors.primary,
                  onPressed: _onLogout,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Screen 32 — Detailed User Profile View.
class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  final ProfileViewModel _viewModel = ProfileViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.loadProfile();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _onLogout() async {
    // TODO: Firebase Auth - Sign out current user.
    await _viewModel.logout();
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ScamShieldTopBar(title: 'User Profile'),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          final user = _viewModel.user;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 42,
                  backgroundColor: AppColors.paleBlueGray,
                  child: Icon(
                    Icons.person_outline_rounded,
                    size: 48,
                    color: AppColors.slateGray,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  user.name,
                  style: AppTypography.titleMedium.copyWith(
                    color: AppColors.primaryDark,
                  ),
                ),
                Text(user.email, style: AppTypography.caption),
                if (user.phoneNumber != null)
                  Text(
                    user.phoneNumber!,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _DetailedStatBox(
                        icon: Icons.qr_code_scanner_rounded,
                        value: '${user.scansCount}',
                        label: 'Scans',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _DetailedStatBox(
                        icon: Icons.description_outlined,
                        value: '${user.reportsCount}',
                        label: 'Reports',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _DetailedStatBox(
                        icon: Icons.verified_user_outlined,
                        value: '${user.safeScore}%',
                        label: 'Safe Score',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ACCOUNT',
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusLarge),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    children: [
                      _MenuRow(
                        icon: Icons.report_outlined,
                        title: 'My Reports',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.fraudReport),
                      ),
                      const Divider(height: 1),
                      _MenuRow(
                        icon: Icons.bookmark_border_rounded,
                        title: 'Saved Reports',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.savedReports),
                      ),
                      const Divider(height: 1),
                      _MenuRow(
                        icon: Icons.lightbulb_outline_rounded,
                        title: 'Safety Tips',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.safetyTips),
                      ),
                      const Divider(height: 1),
                      _MenuRow(
                        icon: Icons.settings_outlined,
                        title: 'Settings',
                        onTap: () =>
                            Navigator.of(context).pushNamed(AppRoutes.settings),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: 'Log Out',
                  backgroundColor: AppColors.dangerRed,
                  icon: Icons.logout_rounded,
                  onPressed: _onLogout,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primaryDark, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTypography.titleMedium.copyWith(
            color: AppColors.primaryDark,
          ),
        ),
        Text(label, style: AppTypography.caption.copyWith(fontSize: 11)),
      ],
    );
  }
}

class _DetailedStatBox extends StatelessWidget {
  const _DetailedStatBox({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.primaryDark,
            ),
          ),
          Text(label, style: AppTypography.caption.copyWith(fontSize: 11)),
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailingText,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final String? trailingText;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryDark),
      title: Text(
        title,
        style: AppTypography.bodyMedium.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null)
            Text(
              trailingText!,
              style: AppTypography.caption,
            ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
        ],
      ),
      onTap: onTap,
    );
  }
}
