import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/safety/model/emergency_step_model.dart';
import 'package:scam_shield/features/safety/model/safety_repository.dart';
import 'package:scam_shield/features/safety/model/safety_tip_model.dart';

/// ViewModel for Safety Tips (Screen 30) and Emergency Guidance (Screen 31).
class SafetyViewModel extends BaseViewModel {
  SafetyViewModel({SafetyRepository? safetyRepository})
      : _safetyRepository = safetyRepository ?? SafetyRepository();

  final SafetyRepository _safetyRepository;

  int _expandedTipIndex = 0;
  int get expandedTipIndex => _expandedTipIndex;

  List<SafetyTipModel> _tips = const [];
  List<SafetyTipModel> get tips => _tips;

  List<EmergencyStepModel> get emergencySteps =>
      _safetyRepository.fetchEmergencySteps();

  void loadTips() {
    _tips = _safetyRepository.fetchSafetyTips();
    safeNotifyListeners();
  }

  void toggleTip(int index) {
    _expandedTipIndex = _expandedTipIndex == index ? -1 : index;
    safeNotifyListeners();
  }
}
