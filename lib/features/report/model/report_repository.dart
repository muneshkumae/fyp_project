import 'package:scam_shield/core/services/firestore_service.dart';
import 'package:scam_shield/features/report/model/fraud_report_model.dart';

/// Repository for submitting fraud reports to Firestore & Storage.
class ReportRepository {
  ReportRepository({FirestoreService? firestoreService})
      : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  Future<void> submitFraudReport(FraudReportModel report) {
    // TODO: Firebase Firestore & Storage - Submit report & upload evidence.
    return _firestoreService.submitScamReport(
      category: report.category,
      details: report.details,
      screenshotPath: report.screenshotPath,
    );
  }
}
