import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../services/firebase_auth_service.dart';

class AppAuthProvider extends ChangeNotifier {
  AppAuthProvider({FirebaseAuthService? authService})
      : _authService = authService ?? FirebaseAuthService() {
    _authSub = _authService.authStateChanges().listen(_onAuthChanged);
  }

  final FirebaseAuthService _authService;
  StreamSubscription<User?>? _authSub;

  bool _isCheckingAuthState = true;
  bool _isLoading = false;
  String? _errorMessage;
  String? _userId;

  bool get isCheckingAuthState => _isCheckingAuthState;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _userId != null;
  String? get userId => _userId;
  String? get errorMessage => _errorMessage;

  void _onAuthChanged(User? user) {
    _userId = user?.uid;
    _isCheckingAuthState = false;
    notifyListeners();
  }

  Future<void> loginOrRegister({
    required String email,
    required String password,
    required bool isRegister,
  }) async {
    try {
      _setLoading(true);
      _errorMessage = null;

      if (isRegister) {
        await _authService.register(email: email, password: password);
      } else {
        await _authService.login(email: email, password: password);
      }
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'Authentication failed. Please try again.';
      notifyListeners();
    } catch (_) {
      _errorMessage = 'Unexpected error. Please try again.';
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    try {
      _setLoading(true);
      await _authService.logout();
    } finally {
      _setLoading(false);
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }
}
