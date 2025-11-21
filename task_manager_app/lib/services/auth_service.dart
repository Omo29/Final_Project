import 'dart:async';
import 'package:task_manager_app/models/user.dart';
import 'package:task_manager_app/config/constants.dart';

class AuthService {
  User? _currentUser;
  final StreamController<User?> _authController = StreamController<User?>.broadcast();

  // Simple in-memory "database" of users: email -> (name, password, id)
  final Map<String, _UserRecord> _users = {};

  Stream<User?> get authStateChanges => _authController.stream;
  User? get currentUser => _currentUser;

  Future<User> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));

    if (name.trim().isEmpty) {
      throw AuthException('Name is required.');
    }
    if (!_isValidEmail(email)) {
      throw AuthException('Enter a valid email.');
    }
    if (password.length < AppConstants.passwordMinLength) {
      throw AuthException('Password must be at least ${AppConstants.passwordMinLength} characters.');
    }
    if (_users.containsKey(email.toLowerCase())) {
      throw AuthException('An account with this email already exists.');
    }

    final id = 'u_${DateTime.now().millisecondsSinceEpoch}';
    _users[email.toLowerCase()] = _UserRecord(id: id, name: name.trim(), email: email, password: password);
    _currentUser = User(id: id, name: name.trim(), email: email);
    _authController.add(_currentUser);
    return _currentUser!;
  }

  Future<User> login({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (!_isValidEmail(email)) {
      throw AuthException('Enter a valid email.');
    }
    final rec = _users[email.toLowerCase()];
    if (rec == null || rec.password != password) {
      throw AuthException('Invalid email or password.');
    }
    _currentUser = User(id: rec.id, name: rec.name, email: rec.email);
    _authController.add(_currentUser);
    return _currentUser!;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUser = null;
    _authController.add(null);
  }

  bool _isValidEmail(String email) {
    final v = email.trim();
    return v.isNotEmpty && v.contains('@') && v.contains('.');
  }

  void dispose() {
    _authController.close();
  }
}

class _UserRecord {
  final String id;
  final String name;
  final String email;
  final String password;
  _UserRecord({required this.id, required this.name, required this.email, required this.password});
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  @override
  String toString() => 'AuthException: $message';
}
