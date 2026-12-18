import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/auth/model/auth_repository.dart';
import 'package:scam_shield/features/auth/model/user_model.dart';
import 'package:scam_shield/features/profile/model/notification_model.dart';
import 'package:scam_shield/features/profile/model/user_repository.dart';

/// ViewModel for Profile, User Profile, Edit Profile, Settings, Language,
/// Notifications, and Change Password screens.
class ProfileViewModel extends BaseViewModel {
  ProfileViewModel({
    UserRepository? userRepository,
    AuthRepository? authRepository,
  })  : _userRepository = userRepository ?? UserRepository(),
        _authRepository = authRepository ?? AuthRepository();

  final UserRepository _userRepository;
  final AuthRepository _authRepository;

  UserModel _user = const UserModel(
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
  UserModel get user => _user;

  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _autoScanEnabled = true;
  String _selectedLanguage = 'English';
  List<NotificationItemModel> _notifications = const [];

  bool get notificationsEnabled => _notificationsEnabled;
  bool get darkModeEnabled => _darkModeEnabled;
  bool get autoScanEnabled => _autoScanEnabled;
  String get selectedLanguage => _selectedLanguage;
  List<NotificationItemModel> get notifications => _notifications;

  static const List<String> languages = [
    'English',
    'Urdu',
    'Sindhi',
    'Punjabi',
  ];

  Future<void> loadProfile() async {
    setLoading(true);
    // TODO: Firebase Firestore - Fetch current user's profile document.
    _user = await _userRepository.fetchProfile();
    setLoading(false);
  }

  Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
    required String dob,
    required String gender,
  }) async {
    setLoading(true);
    _user = _user.copyWith(
      name: name,
      email: email,
      phoneNumber: phone,
      dateOfBirth: dob,
      gender: gender,
    );
    // TODO: Firebase Firestore & Storage - Save updated user doc & photo URL.
    await _userRepository.updateProfile(_user);
    setLoading(false);
  }

  void toggleNotifications(bool value) {
    _notificationsEnabled = value;
    // TODO: Firebase Messaging - Subscribe/unsubscribe FCM scam alert topics.
    safeNotifyListeners();
  }

  void toggleDarkMode(bool value) {
    _darkModeEnabled = value;
    safeNotifyListeners();
  }

  void toggleAutoScan(bool value) {
    _autoScanEnabled = value;
    safeNotifyListeners();
  }

  void setLanguage(String lang) {
    _selectedLanguage = lang;
    // TODO: Firebase Firestore - Persist preferred language in `users/{uid}`.
    safeNotifyListeners();
  }

  Future<void> loadNotifications() async {
    setLoading(true);
    // TODO: Firebase Firestore & FCM - Fetch user notifications.
    _notifications = await _userRepository.fetchNotifications();
    setLoading(false);
  }

  void markAllNotificationsRead() {
    // TODO: Firebase Firestore - Batch update `isRead: true` in `notifications`.
    _notifications =
        _notifications.map((n) => n.copyWith(isRead: true)).toList();
    safeNotifyListeners();
  }

  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (newPassword.length < 8 || newPassword != confirmPassword) {
      setError('Ensure passwords match and are at least 8 characters.');
      return false;
    }
    clearError();
    setLoading(true);
    // TODO: Firebase Auth - Reauthenticate and update password.
    await _authRepository.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
    setLoading(false);
    return true;
  }

  Future<void> logout() async {
    // TODO: Firebase Auth - Sign out current session.
    await _authRepository.logout();
  }
}
