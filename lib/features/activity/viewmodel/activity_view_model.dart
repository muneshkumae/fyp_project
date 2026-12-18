import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/activity/model/activity_repository.dart';
import 'package:scam_shield/features/scan/model/scan_record_model.dart';

enum ActivityFilter { all, messages, links, phone, email }

/// ViewModel for Recent Activity (with filter tabs), Scan History,
/// and Saved Reports.
class ActivityViewModel extends BaseViewModel {
  ActivityViewModel({ActivityRepository? activityRepository})
      : _activityRepository = activityRepository ?? ActivityRepository();

  final ActivityRepository _activityRepository;

  ActivityFilter _selectedFilter = ActivityFilter.all;
  ActivityFilter get selectedFilter => _selectedFilter;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  List<ScanRecordModel> _activities = const [];
  List<ScanRecordModel> _savedReports = const [];

  List<ScanRecordModel> get filteredActivities {
    Iterable<ScanRecordModel> items = _activities;
    items = switch (_selectedFilter) {
      ActivityFilter.all => items,
      ActivityFilter.messages =>
        items.where((e) => e.type == ScanType.message),
      ActivityFilter.links => items.where((e) => e.type == ScanType.link),
      ActivityFilter.phone => items.where((e) => e.type == ScanType.phone),
      ActivityFilter.email => items.where((e) => e.type == ScanType.email),
    };
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      items = items.where(
        (e) =>
            e.title.toLowerCase().contains(q) ||
            e.contentPreview.toLowerCase().contains(q),
      );
    }
    return items.toList();
  }

  List<ScanRecordModel> get filteredSavedReports {
    if (_searchQuery.isEmpty) return _savedReports;
    final q = _searchQuery.toLowerCase();
    return _savedReports
        .where(
          (e) =>
              e.title.toLowerCase().contains(q) ||
              e.contentPreview.toLowerCase().contains(q),
        )
        .toList();
  }

  Future<void> loadActivities() async {
    setLoading(true);
    // TODO: Firebase Firestore - Stream or fetch scan_history for current user.
    _activities = await _activityRepository.fetchRecentActivity();
    setLoading(false);
  }

  Future<void> loadSavedReports() async {
    setLoading(true);
    // TODO: Firebase Firestore - Fetch saved_reports for current user.
    _savedReports = await _activityRepository.fetchSavedReports();
    setLoading(false);
  }

  void setFilter(ActivityFilter filter) {
    if (_selectedFilter == filter) return;
    _selectedFilter = filter;
    safeNotifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    safeNotifyListeners();
  }

  Future<void> clearAllHistory() async {
    // TODO: Firebase Firestore - Clear scan_history documents.
    await _activityRepository.clearHistory();
    _activities = const [];
    safeNotifyListeners();
  }
}
