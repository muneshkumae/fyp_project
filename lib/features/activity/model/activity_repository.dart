import 'package:scam_shield/core/services/firestore_service.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Repository for Recent Activity, Scan History, and Saved Reports.
class ActivityRepository {
  ActivityRepository({FirestoreService? firestoreService})
      : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  Future<List<ScanRecordModel>> fetchRecentActivity() {
    // TODO: Firebase Firestore - Fetch `users/{uid}/scan_history` collection.
    return _firestoreService.getRecentActivity();
  }

  Future<List<ScanRecordModel>> fetchSavedReports() {
    // TODO: Firebase Firestore - Fetch `users/{uid}/saved_reports` collection.
    return _firestoreService.getSavedReports();
  }

  Future<void> clearHistory() {
    // TODO: Firebase Firestore - Clear user's scan history.
    return _firestoreService.clearScanHistory();
  }
}
