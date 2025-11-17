// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'package:http/http.dart' as http;

/// Simple in-memory "storage" (NOT secure, and resets when app restarts)
class FlutterSecureStorage {
  const FlutterSecureStorage();

  static final Map<String, String> _memory = {};

  Future<void> write({required String key, required String value}) async {
    _memory[key] = value;
  }

  Future<String?> read({required String key}) async {
    return _memory[key];
  }

  Future<void> delete({required String key}) async {
    _memory.remove(key);
  }
}

class AuthService {
  static const _baseUrl = 'http://127.0.0.1:8000'; // for Flutter web on same machine
  // For Android emulator use: http://10.0.2.2:8000

  final _storage = const FlutterSecureStorage();

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    final uri = Uri.parse('$_baseUrl/api/auth/register');

    final res = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': password,
        'phone': phone,
      }),
    );

    final data = jsonDecode(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return data as Map<String, dynamic>;
    } else {
      throw Exception(data['message'] ?? 'Registration failed');
    }
  }

  Future<void> login({
  required String email,
  required String password,
}) async {
  final uri = Uri.parse('$_baseUrl/api/auth/login');

  final res = await http.post(
    uri,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'email': email, 'password': password}),
  );

  final data = jsonDecode(res.body);

  if (res.statusCode == 200) {
    final token = data['token'] as String;
    await _storage.write(key: 'auth_token', value: token);
  } else {
    throw Exception(data['message'] ?? 'Login failed');
  }
}


  Future<Map<String, dynamic>?> currentUser() async {
    final token = await _storage.read(key: 'auth_token');
    if (token == null) return null;

    final uri = Uri.parse('$_baseUrl/api/user');
    final res = await http.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body) as Map<String, dynamic>;
    }
    return null;
  }

  Future<void> logout() async {
    final token = await _storage.read(key: 'auth_token');
    if (token == null) return;

    final uri = Uri.parse('$_baseUrl/api/logout');
    await http.post(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );
    await _storage.delete(key: 'auth_token');
  }
}