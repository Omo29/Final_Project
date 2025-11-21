import 'package:task_manager_app/models/user.dart';
import 'package:task_manager_app/services/auth_service.dart';

class AuthRepository {
  final AuthService _service;

  AuthRepository(this._service);

  Stream<User?> get authState => _service.authStateChanges;

  User? get currentUser => _service.currentUser;

  Future<User> register(String name, String email, String password) {
    return _service.register(name: name, email: email, password: password);
  }

  Future<User> login(String email, String password) {
    return _service.login(email: email, password: password);
  }

  Future<void> logout() {
    return _service.logout();
  }
}
