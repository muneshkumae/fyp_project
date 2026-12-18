import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/report/model/fraud_report_model.dart';
import 'package:scam_shield/features/report/model/report_repository.dart';

/// ViewModel for Screen 25 (Fraud Report).
class ReportViewModel extends BaseViewModel {
  ReportViewModel({ReportRepository? reportRepository})
      : _reportRepository = reportRepository ?? ReportRepository();

  final ReportRepository _reportRepository;

  static const List<String> categories = [
    'SMS',
    'Link',
    'Phone Number',
    'Email',
    'Other',
  ];

  String _selectedCategory = 'SMS';
  String get selectedCategory => _selectedCategory;

  String? _screenshotName;
  String? get screenshotName => _screenshotName;

  void setCategory(String category) {
    _selectedCategory = category;
    safeNotifyListeners();
  }

  void attachMockScreenshot() {
    // TODO: Image Picker + Firebase Storage - Pick image from gallery and store path.
    _screenshotName = 'scam_screenshot_preview.png';
    safeNotifyListeners();
  }

  Future<bool> submitReport(String details) async {
    if (details.trim().isEmpty) {
      setError('Please enter fraud details before submitting.');
      return false;
    }
    clearError();
    setLoading(true);
    // TODO: Firebase Firestore & Storage - Submit report & upload screenshot.
    await _reportRepository.submitFraudReport(
      FraudReportModel(
        category: _selectedCategory,
        details: details.trim(),
        screenshotPath: _screenshotName,
      ),
    );
    setLoading(false);
    return true;
  }
}
