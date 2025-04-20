import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  bool _isAuthenticated = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Manual validation (replace with real logic later)
    if (username.isEmpty || password.isEmpty) {
      _errorMessage = 'Please enter both username and password';
    } else if (username != "admin" || password != "admin123") {
      _errorMessage = 'Invalid credentials';
    } else {
      _errorMessage = null;
      _isAuthenticated = true;
    }

    _isLoading = false;
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
