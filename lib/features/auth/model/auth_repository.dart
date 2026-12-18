import 'package:scam_shield/core/services/firebase_auth_service.dart';
import 'package:scam_shield/core/services/firestore_service.dart';
import 'package:scam_shield/features/auth/model/user_model.dart';

/// Repository mediating between Auth ViewModels and Firebase services.
class AuthRepository {
  AuthRepository({
    FirebaseAuthService? authService,
    FirestoreService? firestoreService,
  })  : _authService = authService ?? FirebaseAuthService(),
        _firestoreService = firestoreService ?? FirestoreService();

  final FirebaseAuthService _authService;
  final FirestoreService _firestoreService;

  Future<bool> hasActiveSession() {
    // TODO: Firebase Auth - Delegates to FirebaseAuthService.isUserSignedIn().
    return _authService.isUserSignedIn();
  }

  Future<UserModel?> login({
    required String email,
    required String password,
  }) {
    // TODO: Firebase Auth & Firestore - Sign in via FirebaseAuth, then fetch profile.
    return _authService.signInWithEmail(email: email, password: password);
  }

  Future<UserModel?> loginWithGoogle() {
    // TODO: Firebase Auth - Google Sign-In flow.
    return _authService.signInWithGoogle();
  }

  Future<UserModel?> loginWithApple() {
    // TODO: Firebase Auth - Apple Sign-In flow.
    return _authService.signInWithApple();
  }

  Future<UserModel?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final user = await _authService.signUpWithEmail(
      name: name,
      email: email,
      password: password,
    );
    if (user != null) {
      // TODO: Firebase Firestore - Save initial user profile in `users/{uid}`.
      await _firestoreService.saveUserProfile(user);
    }
    return user;
  }

  Future<void> sendPasswordReset(String email) {
    // TODO: Firebase Auth - Trigger password reset email / OTP.
    return _authService.sendPasswordReset(email);
  }

  Future<bool> verifyOtp(String code) {
    // TODO: Firebase Auth / Cloud Functions - Verify OTP code.
    return _authService.verifyOtpCode(code);
  }

  Future<void> resetPassword(String newPassword) {
    // TODO: Firebase Auth - Confirm new password.
    return _authService.confirmNewPassword(newPassword);
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) {
    // TODO: Firebase Auth - Reauthenticate and update password.
    return _authService.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }

  Future<void> logout() {
    // TODO: Firebase Auth - Sign out.
    return _authService.signOut();
  }
}
