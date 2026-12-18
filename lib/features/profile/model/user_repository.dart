import 'package:scam_shield/core/services/firestore_service.dart';
import 'package:scam_shield/features/auth/model/user_model.dart';
import 'package:scam_shield/features/profile/model/notification_model.dart';

/// Repository for user profile, settings, and notifications.
class UserRepository {
  UserRepository({FirestoreService? firestoreService})
      : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  Future<UserModel> fetchProfile() {
    // TODO: Firebase Firestore - Fetch current user's profile document.
    return _firestoreService.getUserProfile();
  }

  Future<void> updateProfile(UserModel user) {
    // TODO: Firebase Firestore - Update `users/{uid}` document.
    return _firestoreService.saveUserProfile(user);
  }

  Future<List<NotificationItemModel>> fetchNotifications() {
    // TODO: Firebase Firestore & FCM - Fetch user notifications.
    return _firestoreService.getNotifications();
  }
}
