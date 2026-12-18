import 'package:scam_shield/core/widgets/status_badge.dart';

enum ScanType { message, link, phone, email, file, qr, report }

/// Represents a scan activity, history entry, or saved fraud report.
class ScanRecordModel {
  const ScanRecordModel({
    required this.id,
    required this.type,
    required this.title,
    required this.contentPreview,
    required this.timestamp,
    required this.status,
    required this.riskLevel,
    required this.recommendedAction,
    this.domainAge,
    this.sslStatus,
    this.isSaved = false,
  });

  final String id;
  final ScanType type;
  final String title;
  final String contentPreview;
  final String timestamp;
  final RiskStatus status;
  final String riskLevel;
  final String recommendedAction;
  final String? domainAge;
  final String? sslStatus;
  final bool isSaved;

  String get typeLabel => switch (type) {
        ScanType.message => 'Messages',
        ScanType.link => 'Links',
        ScanType.phone => 'Phone',
        ScanType.email => 'Email',
        ScanType.file => 'File',
        ScanType.qr => 'QR',
        ScanType.report => 'Report',
      };

  // TODO: Firebase Firestore - Add fromDocument(DocumentSnapshot) and toMap()
  // for `users/{uid}/scan_history` and `users/{uid}/saved_reports` collections.
}
