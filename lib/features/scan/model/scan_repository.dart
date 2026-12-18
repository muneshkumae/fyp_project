import 'package:scam_shield/core/services/firestore_service.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Repository for scanning messages, links, phones, and emails.
class ScanRepository {
  ScanRepository({FirestoreService? firestoreService})
      : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  Future<ScanRecordModel> scanContent({
    required ScanType type,
    required String content,
  }) {
    // TODO: Firebase - Calls Cloud Function / Firestore scam engine.
    return _firestoreService.analyzeAndSaveScan(type: type, content: content);
  }
}
