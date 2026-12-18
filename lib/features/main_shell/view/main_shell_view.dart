import 'package:flutter/material.dart';
import 'package:scam_shield/core/constants/app_colors.dart';
import 'package:scam_shield/features/activity/view/recent_activity_view.dart';
import 'package:scam_shield/features/home/view/home_view.dart';
import 'package:scam_shield/features/main_shell/viewmodel/main_shell_view_model.dart';
import 'package:scam_shield/features/profile/view/profile_view.dart';
import 'package:scam_shield/features/scan/view/check_link_view.dart';
import 'package:scam_shield/features/scan/view/scan_message_view.dart';

/// Main bottom-navigation shell hosting the 5 primary ScamShield tabs.
class MainShellView extends StatefulWidget {
  const MainShellView({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShellView> createState() => _MainShellViewState();
}

class _MainShellViewState extends State<MainShellView> {
  late final MainShellViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = MainShellViewModel()..setTab(widget.initialIndex);
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final pages = [
          HomeView(onSwitchTab: _viewModel.setTab),
          const ScanMessageView(),
          const CheckLinkView(),
          const RecentActivityView(),
          const ProfileView(),
        ];

        return Scaffold(
          body: IndexedStack(
            index: _viewModel.currentIndex,
            children: pages,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _viewModel.currentIndex,
            onTap: _viewModel.setTab,
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.white,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.neutralGray,
            selectedFontSize: 11,
            unselectedFontSize: 11,
            items: _viewModel.tabs
                .map(
                  (tab) => BottomNavigationBarItem(
                    icon: Icon(tab.icon),
                    activeIcon: Icon(tab.activeIcon),
                    label: tab.label,
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
