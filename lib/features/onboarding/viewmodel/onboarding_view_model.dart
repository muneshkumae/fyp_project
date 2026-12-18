import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/onboarding/model/onboarding_slide_model.dart';

/// ViewModel for Screens 02-04 (Onboarding carousel).
class OnboardingViewModel extends BaseViewModel {
  final List<OnboardingSlideModel> slides = OnboardingSlideModel.defaultSlides;

  int _currentPage = 0;

  int get currentPage => _currentPage;
  bool get isLastPage => _currentPage == slides.length - 1;

  void onPageChanged(int index) {
    if (_currentPage == index) return;
    _currentPage = index;
    safeNotifyListeners();
  }
}
