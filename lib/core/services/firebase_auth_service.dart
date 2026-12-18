import 'package:scam_shield/features/auth/model/user_model.dart';

/// Service responsible for authentication operations.
///
/// Currently runs in UI-only mock mode. Replace the method bodies with
/// `firebase_auth` calls when connecting the Firebase backend.
class FirebaseAuthService {
  // TODO: Firebase Auth - Uncomment after adding `firebase_auth` to pubspec.yaml:
  // final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Checks whether a user session already exists.
  Future<bool> isUserSignedIn() async {
    // TODO: Firebase Auth - Replace with `_auth.currentUser != null`.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return false;
  }

  /// Signs in a user using email and password.
  Future<UserModel?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    // TODO: Firebase Auth - Use `_auth.signInWithEmailAndPassword(email: email, password: password)`.
    return UserModel(
      uid: 'mock_uid_001',
      name: 'Your Name',
      email: email.isEmpty ? 'you@example.com' : email,
      phoneNumber: '+1 (555) 123-4567',
    );
  }

  /// Signs in using Google OAuth.
  Future<UserModel?> signInWithGoogle() async {
    // TODO: Firebase Auth - Use GoogleSignIn + `GoogleAuthProvider.credential(...)`
    // and `_auth.signInWithCredential(credential)`.
    return const UserModel(
      uid: 'mock_google_001',
      name: 'Your Name',
      email: 'you@example.com',
      phoneNumber: '+1 (555) 123-4567',
    );
  }

  /// Signs in using Apple OAuth.
  Future<UserModel?> signInWithApple() async {
    // TODO: Firebase Auth - Use `OAuthProvider('apple.com')` and
    // `_auth.signInWithProvider(appleProvider)`.
    return const UserModel(
      uid: 'mock_apple_001',
      name: 'Your Name',
      email: 'you@example.com',
      phoneNumber: '+1 (555) 123-4567',
    );
  }

  /// Registers a new user account with email and password.
  Future<UserModel?> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    // TODO: Firebase Auth - Use `_auth.createUserWithEmailAndPassword(...)`
    // and `credential.user?.updateDisplayName(name)`.
    return UserModel(
      uid: 'mock_uid_001',
      name: name.isEmpty ? 'Your Name' : name,
      email: email.isEmpty ? 'you@example.com' : email,
    );
  }

  /// Sends password reset email / OTP code.
  Future<void> sendPasswordReset(String email) async {
    // TODO: Firebase Auth - Call `_auth.sendPasswordResetEmail(email: email)`
    // or a Firebase Cloud Function for 4-digit OTP email verification.
  }

  /// Verifies the 4-digit OTP code.
  Future<bool> verifyOtpCode(String code) async {
    // TODO: Firebase Auth / Cloud Functions - Verify OTP against backend record.
    return code.length == 4;
  }

  /// Resets password after verification.
  Future<void> confirmNewPassword(String newPassword) async {
    // TODO: Firebase Auth - Call `_auth.confirmPasswordReset(...)` or
    // `_auth.currentUser?.updatePassword(newPassword)`.
  }

  /// Changes password for a logged-in user.
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    // TODO: Firebase Auth - Reauthenticate with `EmailAuthProvider.credential`
    // then call `_auth.currentUser?.updatePassword(newPassword)`.
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    // TODO: Firebase Auth - Call `await _auth.signOut();`.
  }
}
