import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';
import 'package:scam_shield/features/scan/model/scan_repository.dart';

/// ViewModel for Scan Message, Check Link, and dedicated checkers.
class ScanViewModel extends BaseViewModel {
  ScanViewModel({ScanRepository? scanRepository})
      : _scanRepository = scanRepository ?? ScanRepository();

  final ScanRepository _scanRepository;

  Future<ScanRecordModel?> runScan({
    required ScanType type,
    required String input,
  }) async {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      setError('Please enter content to scan.');
      return null;
    }
    clearError();
    setLoading(true);
    // TODO: Firebase - Calls Cloud Function / Firestore scam verification.
    final result = await _scanRepository.scanContent(
      type: type,
      content: trimmed,
    );
    setLoading(false);
    return result;
  }
}
