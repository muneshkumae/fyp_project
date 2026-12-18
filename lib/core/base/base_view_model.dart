import 'package:flutter/foundation.dart';

/// Base ViewModel for all MVVM ViewModels in ScamShield.
///
/// Manages common loading/error states and safely guards [notifyListeners]
/// against calls after [dispose].
abstract class BaseViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  bool _isDisposed = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isDisposed => _isDisposed;

  void setLoading(bool value) {
    if (_isLoading == value) return;
    _isLoading = value;
    safeNotifyListeners();
  }

  void setError(String? message) {
    _errorMessage = message;
    safeNotifyListeners();
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    safeNotifyListeners();
  }

  @protected
  void safeNotifyListeners() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
