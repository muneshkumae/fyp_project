import 'dart:async';
import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/auth/model/auth_repository.dart';

/// ViewModel for Screens 05-10 (Login, Sign Up, Forgot Password, OTP, Reset Password).
class AuthViewModel extends BaseViewModel {
  AuthViewModel({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepository();

  final AuthRepository _authRepository;

  bool _agreedToTerms = true;
  bool get agreedToTerms => _agreedToTerms;

  int _resendSeconds = 59;
  int get resendSeconds => _resendSeconds;
  Timer? _resendTimer;

  String _newPassword = '';
  bool get hasMinLength => _newPassword.length >= 8;
  bool get hasNumberOrSymbol =>
      RegExp(r'[0-9!@#$%^&*(),.?":{}|<>]').hasMatch(_newPassword);
  bool get hasMixedCase =>
      RegExp(r'[A-Z]').hasMatch(_newPassword) &&
      RegExp(r'[a-z]').hasMatch(_newPassword);

  void toggleTerms(bool? value) {
    _agreedToTerms = value ?? false;
    safeNotifyListeners();
  }

  void updateNewPassword(String value) {
    _newPassword = value;
    safeNotifyListeners();
  }

  void startOtpTimer() {
    _resendTimer?.cancel();
    _resendSeconds = 59;
    safeNotifyListeners();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isDisposed || _resendSeconds <= 0) {
        timer.cancel();
        return;
      }
      _resendSeconds--;
      safeNotifyListeners();
    });
  }

  Future<bool> login({required String email, required String password}) async {
    clearError();
    setLoading(true);
    // TODO: Firebase Auth - Handle FirebaseAuthException error codes here.
    final user = await _authRepository.login(email: email, password: password);
    setLoading(false);
    return user != null;
  }

  Future<bool> loginWithGoogle() async {
    setLoading(true);
    // TODO: Firebase Auth - Handle Google sign-in cancellation/errors.
    final user = await _authRepository.loginWithGoogle();
    setLoading(false);
    return user != null;
  }

  Future<bool> loginWithApple() async {
    setLoading(true);
    // TODO: Firebase Auth - Handle Apple sign-in errors.
    final user = await _authRepository.loginWithApple();
    setLoading(false);
    return user != null;
  }

  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    clearError();
    if (!_agreedToTerms) {
      setError('Please agree to the Terms of Service & Privacy Policy.');
      return false;
    }
    setLoading(true);
    // TODO: Firebase Auth & Firestore - Create account and save user profile.
    final user = await _authRepository.register(
      name: name,
      email: email,
      password: password,
    );
    setLoading(false);
    return user != null;
  }

  Future<void> sendResetLink(String email) async {
    setLoading(true);
    // TODO: Firebase Auth - Send reset email / OTP.
    await _authRepository.sendPasswordReset(email);
    setLoading(false);
  }

  Future<bool> verifyOtp(String code) async {
    setLoading(true);
    // TODO: Firebase Auth / Cloud Functions - Validate OTP.
    final ok = await _authRepository.verifyOtp(code);
    setLoading(false);
    if (!ok) {
      setError('Please enter the 4-digit verification code.');
    }
    return ok;
  }

  Future<bool> submitNewPassword({
    required String password,
    required String confirmPassword,
  }) async {
    if (password.isEmpty || password != confirmPassword) {
      setError('Passwords do not match.');
      return false;
    }
    setLoading(true);
    // TODO: Firebase Auth - Confirm new password reset.
    await _authRepository.resetPassword(password);
    setLoading(false);
    return true;
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    super.dispose();
  }
}
