import 'package:flutter/foundation.dart';
import '../data/models/auth_model.dart';
import '../data/models/user_model.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/user_repository.dart';
import '../core/utils/logger.dart';

/// Provider for managing authentication state
class AuthProvider with ChangeNotifier {
  final AuthRepository _authRepository;
  final UserRepository _userRepository;

  AuthProvider({AuthRepository? authRepository, UserRepository? userRepository})
    : _authRepository = authRepository ?? AuthRepository(),
      _userRepository = userRepository ?? UserRepository();

  UserModel? _currentUser;
  String? _token;
  bool _isLoading = false;
  String? _error;
  bool _isAuthenticated = false;

  // Getters
  UserModel? get currentUser => _currentUser;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _isAuthenticated;

  /// Login user
  Future<bool> login(String username, String password) async {
    _setLoading(true);
    _error = null;

    try {
      Logger.info('Attempting to login user: $username');

      final request = LoginRequest(username: username, password: password);

      final response = await _authRepository.login(request);
      _token = response.token;

      // In a real app, you would decode the token to get user ID
      // For demo purposes, we'll use a hardcoded user ID
      // You should implement proper JWT token decoding
      await _loadUserProfile(1); // Using user ID 1 for demo

      _isAuthenticated = true;
      Logger.info('Login successful');

      _setLoading(false);
      return true;
    } catch (e) {
      _error = 'Login failed. Please check your credentials.';
      _isAuthenticated = false;
      Logger.error('Login failed', error: e);
      _setLoading(false);
      return false;
    }
  }

  /// Load user profile
  Future<void> _loadUserProfile(int userId) async {
    try {
      _currentUser = await _userRepository.fetchUserById(userId);
      Logger.info('User profile loaded: ${_currentUser?.username}');
    } catch (e) {
      Logger.error('Failed to load user profile', error: e);
    }
  }

  /// Register new user
  Future<bool> register(UserModel user) async {
    _setLoading(true);
    _error = null;

    try {
      Logger.info('Attempting to register user: ${user.username}');

      await _userRepository.createUser(user);

      // After registration, automatically login
      return await login(user.username, user.password ?? '');
    } catch (e) {
      _error = 'Registration failed. Please try again.';
      Logger.error('Registration failed', error: e);
      _setLoading(false);
      return false;
    }
  }

  /// Logout user
  void logout() {
    _currentUser = null;
    _token = null;
    _isAuthenticated = false;
    _error = null;
    Logger.info('User logged out');
    notifyListeners();
  }

  /// Update user profile
  Future<bool> updateProfile(UserModel updatedUser) async {
    if (_currentUser == null) return false;

    _setLoading(true);
    _error = null;

    try {
      Logger.info('Updating user profile');

      final user = await _userRepository.updateUser(
        _currentUser!.id,
        updatedUser,
      );

      _currentUser = user;
      Logger.info('Profile updated successfully');

      _setLoading(false);
      return true;
    } catch (e) {
      _error = 'Failed to update profile.';
      Logger.error('Profile update failed', error: e);
      _setLoading(false);
      return false;
    }
  }

  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _authRepository.dispose();
    _userRepository.dispose();
    super.dispose();
  }
}
