import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/main_shell/model/nav_tab_model.dart';

/// Manages the 5-tab bottom navigation shell.
class MainShellViewModel extends BaseViewModel {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;
  List<NavTabModel> get tabs => NavTabModel.tabs;

  void setTab(int index) {
    if (_currentIndex == index) return;
    _currentIndex = index;
    safeNotifyListeners();
  }
}
