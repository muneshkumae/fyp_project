/// Model representing a user-submitted fraud report.
class FraudReportModel {
  const FraudReportModel({
    required this.category,
    required this.details,
    this.screenshotPath,
  });

  final String category;
  final String details;
  final String? screenshotPath;

  // TODO: Firebase Firestore - Add toMap() with `FieldValue.serverTimestamp()`
  // for `scam_reports` collection.
}
