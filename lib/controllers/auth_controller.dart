import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../enums/auth_state_enum.dart';

class AuthController {
  static const String _emailKey = 'remembered_email';
  static const String _passwordKey = 'remembered_password';
  static const String _rememberMeKey = 'remember_me';

  // In-memory user store simulating a database
  static final List<UserModel> _registeredUsers = [];

  AuthState _authState = AuthState.unauthenticated;
  UserModel? _currentUser;

  AuthState get authState => _authState;
  UserModel? get currentUser => _currentUser;

  void registerUser(UserModel user) {
    _registeredUsers.add(user);
  }

  bool emailExists(String email) {
    return _registeredUsers.any(
      (u) => u.email.toLowerCase() == email.toLowerCase(),
    );
  }

  Future<bool> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    _authState = AuthState.loading;

    await Future.delayed(const Duration(milliseconds: 600));

    try {
      final user = _registeredUsers.firstWhere(
        (u) =>
            u.email.toLowerCase() == email.toLowerCase() &&
            u.password == password,
      );

      _currentUser = user;
      _authState = AuthState.authenticated;

      final prefs = await SharedPreferences.getInstance();
      if (rememberMe) {
        await prefs.setString(_emailKey, email);
        await prefs.setString(_passwordKey, password);
        await prefs.setBool(_rememberMeKey, true);
      } else {
        await prefs.remove(_emailKey);
        await prefs.remove(_passwordKey);
        await prefs.setBool(_rememberMeKey, false);
      }

      return true;
    } catch (_) {
      _authState = AuthState.error;
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    _authState = AuthState.unauthenticated;
  }

  Future<Map<String, dynamic>> getRememberedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    final rememberMe = prefs.getBool(_rememberMeKey) ?? false;
    if (rememberMe) {
      return {
        'email': prefs.getString(_emailKey) ?? '',
        'password': prefs.getString(_passwordKey) ?? '',
        'rememberMe': true,
      };
    }
    return {'email': '', 'password': '', 'rememberMe': false};
  }
}
