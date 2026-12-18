import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/core/constants/app_strings.dart';
import 'package:scam_shield/core/constants/app_typography.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/core/widgets/scam_shield_logo.dart';

/// Shared top app bar matching ScamShield's branded home header or sub-screen bar.
class ScamShieldTopBar extends StatelessWidget implements PreferredSizeWidget {
  const ScamShieldTopBar({
    super.key,
    this.title,
    this.showBrandHeader = false,
    this.showBack = true,
    this.actions,
  });

  final String? title;
  final bool showBrandHeader;
  final bool showBack;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    if (showBrandHeader) {
      return AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: const ScamShieldHeaderLogo(
          subtitle: AppStrings.stayAlertStaySafe,
          center: false,
        ),
        actions: actions ??
            [
              IconButton(
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.notifications),
                icon: const Icon(
                  Icons.notifications_none_rounded,
                  color: AppColors.primaryDark,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.userProfile),
                  child: const CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.paleBlueGray,
                    child: Icon(
                      Icons.person_outline_rounded,
                      size: 18,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),
              ),
            ],
      );
    }

    return AppBar(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.primaryDark,
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: showBack,
      leading: showBack
          ? IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20,
                color: AppColors.primaryDark,
              ),
              onPressed: () => Navigator.of(context).maybePop(),
            )
          : null,
      title: Text(
        title ?? '',
        style: AppTypography.titleMedium.copyWith(
          color: AppColors.primaryDark,
        ),
      ),
      actions: actions,
    );
  }
}
