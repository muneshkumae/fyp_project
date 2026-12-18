import 'package:scam_shield/core/widgets/status_badge.dart';
import 'package:scam_shield/features/auth/model/user_model.dart';
import 'package:scam_shield/features/profile/model/notification_model.dart';
import 'package:scam_shield/features/safety/model/safety_tip_model.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

/// Service responsible for Firestore, Storage, and FCM operations.
///
/// Currently returns UI-only mock data. Replace with Cloud Firestore,
/// Firebase Storage, and Firebase Cloud Messaging calls when integrating backend.
class FirestoreService {
  // TODO: Firebase Firestore - `final FirebaseFirestore _firestore = FirebaseFirestore.instance;`
  // TODO: Firebase Storage - `final FirebaseStorage _storage = FirebaseStorage.instance;`
  // TODO: Firebase Messaging - `final FirebaseMessaging _messaging = FirebaseMessaging.instance;`

  /// Saves or updates user profile in `users/{uid}`.
  Future<void> saveUserProfile(UserModel user) async {
    // TODO: Firebase Firestore - `await _firestore.collection('users').doc(user.uid).set(user.toMap(), SetOptions(merge: true));`
  }

  /// Fetches user profile from `users/{uid}`.
  Future<UserModel> getUserProfile() async {
    // TODO: Firebase Firestore - Fetch `users/{uid}` document for current user.
    return const UserModel(
      uid: 'mock_uid_001',
      name: 'Your Name',
      email: 'you@example.com',
      phoneNumber: '+1 (555) 123-4567',
      dateOfBirth: '1 Jan 2000',
      gender: 'Female',
      scansCount: 128,
      reportsCount: 12,
      safeScore: 92,
    );
  }

  /// Evaluates input content and saves scan record to Firestore.
  Future<ScanRecordModel> analyzeAndSaveScan({
    required ScanType type,
    required String content,
  }) async {
    // TODO: Firebase Cloud Functions / Firestore - Send content to scam
    // detection endpoint and log result under `users/{uid}/scan_history`.
    final lower = content.toLowerCase();
    final bool looksSuspicious = lower.contains('http') ||
        lower.contains('won') ||
        lower.contains('urgent') ||
        lower.contains('verify') ||
        lower.contains('bit.ly') ||
        lower.contains('bank') ||
        lower.contains('login');

    return ScanRecordModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: type,
      title: looksSuspicious ? 'Scam Detected!' : 'Looks Safe',
      contentPreview: content,
      timestamp: 'Just now',
      status: looksSuspicious ? RiskStatus.highRisk : RiskStatus.safe,
      riskLevel: looksSuspicious ? 'High' : 'Low Risk - Safe',
      domainAge: type == ScanType.link ? '2 days' : null,
      sslStatus: type == ScanType.link
          ? (looksSuspicious ? 'Unverified / Suspicious' : 'Valid HTTPS')
          : null,
      recommendedAction: looksSuspicious
          ? 'Do not click on this link, reply to the message, or share any personal information.'
          : 'No threats detected. You can proceed safely, but always stay cautious.',
    );
  }

  /// Fetches recent scan activity for the logged-in user.
  Future<List<ScanRecordModel>> getRecentActivity() async {
    // TODO: Firebase Firestore - Query `users/{uid}/scan_history` ordered by `createdAt` desc.
    return const [
      ScanRecordModel(
        id: '1',
        type: ScanType.link,
        title: 'Link Scan',
        contentPreview: 'https://login-secure-update.com/verify',
        timestamp: 'Today, 10:45 AM',
        status: RiskStatus.highRisk,
        riskLevel: 'High',
        domainAge: '2 days',
        sslStatus: 'Unverified',
        recommendedAction:
            'Avoid clicking this suspicious URL and do not enter credentials.',
      ),
      ScanRecordModel(
        id: '2',
        type: ScanType.message,
        title: 'Message Scan',
        contentPreview:
            'You have won a new iPhone! Click here to claim now: https://bit.ly/fake123',
        timestamp: 'Today, 09:20 AM',
        status: RiskStatus.fraud,
        riskLevel: 'High',
        recommendedAction:
            'Delete this SMS immediately and block the sender number.',
      ),
      ScanRecordModel(
        id: '3',
        type: ScanType.phone,
        title: 'Phone Number Check',
        contentPreview: '+1 (800) 555-0199 — Verified support line',
        timestamp: 'Yesterday, 04:12 PM',
        status: RiskStatus.safe,
        riskLevel: 'Low Risk - Safe',
        recommendedAction: 'No fraud reports associated with this number.',
      ),
      ScanRecordModel(
        id: '4',
        type: ScanType.email,
        title: 'Email Scan',
        contentPreview: 'urgent-account-verify@paypa1-security.com',
        timestamp: 'Yesterday, 11:05 AM',
        status: RiskStatus.warning,
        riskLevel: 'Medium',
        recommendedAction:
            'Verify sender domain carefully before replying or opening links.',
      ),
      ScanRecordModel(
        id: '5',
        type: ScanType.link,
        title: 'Link Scan',
        contentPreview: 'https://support.google.com/accounts',
        timestamp: 'Oct 15, 2024',
        status: RiskStatus.safe,
        riskLevel: 'Low Risk - Safe',
        domainAge: '25 years',
        sslStatus: 'Valid HTTPS',
        recommendedAction: 'No action needed. This link is verified safe.',
      ),
      ScanRecordModel(
        id: '6',
        type: ScanType.message,
        title: 'Message Scan',
        contentPreview: 'Your bank OTP is 492011. Call +1-888-000-111 if not you.',
        timestamp: 'Oct 14, 2024',
        status: RiskStatus.fraud,
        riskLevel: 'High',
        recommendedAction:
            'Never share your OTP or call numbers inside unsolicited texts.',
      ),
    ];
  }

  /// Fetches saved fraud & safety reports.
  Future<List<ScanRecordModel>> getSavedReports() async {
    // TODO: Firebase Firestore - Query `users/{uid}/saved_reports` collection.
    return const [
      ScanRecordModel(
        id: 'sr1',
        type: ScanType.report,
        title: 'Fraud Report',
        contentPreview: 'Fake bank KYC suspension SMS with phishing URL',
        timestamp: 'Today, 09:30 AM',
        status: RiskStatus.fraud,
        riskLevel: 'High',
        recommendedAction: 'Reported to ScamShield community database.',
        isSaved: true,
      ),
      ScanRecordModel(
        id: 'sr2',
        type: ScanType.email,
        title: 'Safe Report',
        contentPreview: 'Password reset request - support@service.com',
        timestamp: 'Yesterday, 06:15 PM',
        status: RiskStatus.safe,
        riskLevel: 'Low Risk - Safe',
        recommendedAction: 'Confirmed legitimate service notification.',
        isSaved: true,
      ),
      ScanRecordModel(
        id: 'sr3',
        type: ScanType.report,
        title: 'Fraud Report',
        contentPreview: 'Prize lottery scam call claiming parcel fee required',
        timestamp: 'Oct 12, 2024',
        status: RiskStatus.fraud,
        riskLevel: 'High',
        recommendedAction: 'Number flagged and blocked in local list.',
        isSaved: true,
      ),
    ];
  }

  /// Submits a fraud report (with optional screenshot upload).
  Future<void> submitScamReport({
    required String category,
    required String details,
    String? screenshotPath,
  }) async {
    // TODO: Firebase Storage - Upload `screenshotPath` to `report_screenshots/{uid}/{timestamp}.png`
    // and get downloadUrl.
    // TODO: Firebase Firestore - Add report document to `scam_reports` collection.
  }

  /// Fetches user notifications.
  Future<List<NotificationItemModel>> getNotifications() async {
    // TODO: Firebase Firestore - Stream `users/{uid}/notifications`.
    return const [
      NotificationItemModel(
        id: 'n1',
        title: 'Scam Alert',
        body: 'Suspicious link detected in recent check, stay safe.',
        timeAgo: '2 mins ago',
        category: NotificationCategory.alert,
      ),
      NotificationItemModel(
        id: 'n2',
        title: 'Safety Tip',
        body: 'Never share your OTP or PIN with anyone.',
        timeAgo: '1 hour ago',
        category: NotificationCategory.safetyTip,
      ),
      NotificationItemModel(
        id: 'n3',
        title: 'Report Approved',
        body: 'Your scam report has been verified and approved.',
        timeAgo: 'Yesterday',
        category: NotificationCategory.reportApproved,
        isRead: true,
      ),
    ];
  }

  /// Fetches safety tips list.
  List<SafetyTipModel> getSafetyTips() {
    return const [
      SafetyTipModel(
        id: 't1',
        title: "Don't click unknown links",
        description:
            'Avoid links in unexpected messages, emails, or social posts. They may lead to phishing sites that steal your passwords or bank details. Always verify the domain before opening.',
      ),
      SafetyTipModel(
        id: 't2',
        title: 'Verify sender email',
        description:
            'Scammers often use look-alike domains (e.g., paypa1.com instead of paypal.com). Always inspect the full sender address before replying.',
      ),
      SafetyTipModel(
        id: 't3',
        title: 'Never share OTP',
        description:
            'Banks and official services never call or text asking for your one-time password, PIN, or security code.',
      ),
      SafetyTipModel(
        id: 't4',
        title: 'Report Scams',
        description:
            'Help protect the community by submitting suspicious numbers, links, and messages using the Fraud Report screen.',
      ),
    ];
  }

  /// Clears user scan history.
  Future<void> clearScanHistory() async {
    // TODO: Firebase Firestore - Batch delete documents in `users/{uid}/scan_history`.
  }
}
