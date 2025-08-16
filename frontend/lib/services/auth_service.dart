import 'package:flutter/foundation.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _error;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null;

  // Initialize auth service
  Future<void> initialize() async {
    try {
      print('AuthService: Initializing...');
      final isAuth = await ApiService.isAuthenticated();
      print('AuthService: Is authenticated: $isAuth');
      if (isAuth) {
        await _loadUserProfile();
      }
    } catch (e) {
      print('AuthService: Initialize error: $e');
      _error = e.toString();
      notifyListeners();
    }
  }

  // Load user profile from stored token
  Future<void> _loadUserProfile() async {
    try {
      _setLoading(true);
      final userData = await ApiService.getProfile();
      _currentUser = User.fromJson(userData);
      _error = null;
    } catch (e) {
      _error = e.toString();
      _currentUser = null;
      await ApiService.removeToken(); // Clear invalid token
    } finally {
      _setLoading(false);
    }
  }

  // Register new user
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);
      _error = null;

      final userData = await ApiService.register(
        name: name,
        email: email,
        password: password,
      );

      _currentUser = User.fromJson(userData);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Login user
  Future<bool> login({required String email, required String password}) async {
    try {
      _setLoading(true);
      _error = null;

      print('AuthService: Starting login process');
      final userData = await ApiService.login(email: email, password: password);
      print('AuthService: Login successful, user data: $userData');

      _currentUser = User.fromJson(userData);
      print('AuthService: User object created: ${_currentUser?.name}');
      notifyListeners();
      return true;
    } catch (e) {
      print('AuthService: Login error: $e');
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Logout user
  Future<void> logout() async {
    try {
      await ApiService.removeToken();
      _currentUser = null;
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Update user profile
  Future<bool> updateProfile({
    String? name,
    String? email,
    String? password,
  }) async {
    try {
      _setLoading(true);
      _error = null;

      final userData = await ApiService.updateProfile(
        name: name,
        email: email,
        password: password,
      );

      _currentUser = User.fromJson(userData);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
