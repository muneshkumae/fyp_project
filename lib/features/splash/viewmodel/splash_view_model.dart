import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/core/routes/app_routes.dart';
import 'package:scam_shield/features/auth/model/auth_repository.dart';
import 'package:scam_shield/features/splash/model/splash_model.dart';

/// ViewModel for Screen 01 (Splash Screen).
class SplashViewModel extends BaseViewModel {
  SplashViewModel({
    AuthRepository? authRepository,
    this.model = const SplashModel(),
  }) : _authRepository = authRepository ?? AuthRepository();

  final AuthRepository _authRepository;
  final SplashModel model;
  Timer? _navigationTimer;

  void initSplash({
    required ValueChanged<String> onNavigate,
    Duration? duration,
  }) {
    _navigationTimer?.cancel();
    _navigationTimer = Timer(
      duration ?? model.duration,
      () async {
        if (isDisposed) return;

        // TODO: Firebase Auth - Check `FirebaseAuth.instance.currentUser != null`
        // via `hasActiveSession()` to send signed-in users straight to MainShell
        // and new/signed-out users to Onboarding/Login.
        final bool isSignedIn = await _authRepository.hasActiveSession();
        if (isDisposed) return;

        final String nextRoute =
            isSignedIn ? AppRoutes.mainShell : AppRoutes.onboarding;
        onNavigate(nextRoute);
      },
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }
}
