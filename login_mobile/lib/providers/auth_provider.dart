import 'package:flutter/material.dart';
import '../models/user.dart';


class AuthProvider extends ChangeNotifier {
  final _service = AuthService();

  User? _user;
  bool _loading = false;

  User? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get loading => _loading;

  Future<void> login(String email, String password) async {
    _loading = true;
    notifyListeners();
    try {
      final result = await _service.login(email, password);
      _user = result['user'] as User;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _loading = true;
    notifyListeners();
    try {
      final result =
          await _service.register(name: name, email: email, password: password);
      _user = result['user'] as User;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> loadUser() async {
    try {
      _user = await _service.me();
      notifyListeners();
    } catch (_) {
      // ignore if token invalid
    }
  }

  Future<void> logout() async {
    await _service.logout();
    _user = null;
    notifyListeners();
  }
  
  static AuthService() {}
}