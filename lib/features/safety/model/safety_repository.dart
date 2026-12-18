import 'package:scam_shield/core/services/firestore_service.dart';
import 'package:scam_shield/features/safety/model/emergency_step_model.dart';
import 'package:scam_shield/features/safety/model/safety_tip_model.dart';

/// Repository for safety tips and emergency guidance steps.
class SafetyRepository {
  SafetyRepository({FirestoreService? firestoreService})
      : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  List<SafetyTipModel> fetchSafetyTips() {
    // TODO: Firebase Firestore - Fetch `safety_tips` collection.
    return _firestoreService.getSafetyTips();
  }

  List<EmergencyStepModel> fetchEmergencySteps() {
    return EmergencyStepModel.immediateSteps;
  }
}
