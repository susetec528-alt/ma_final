import 'dart:convert';
import 'package:login_mobile/models/user.dart' show User;
import 'api_client.dart';

class AuthService {
  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await ApiClient.post('/auth/login', body: {
      'email': email,
      'password': password,
    });

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final token = data['token'] as String;
      await ApiClient.setToken(token);

      final user = User.fromJson(data['user']);
      return {'user': user, 'token': token};
    }

    throw Exception('Login failed: ${res.body}');
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final res = await ApiClient.post('/auth/register', body: {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': password,
    });

    if (res.statusCode == 201) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final token = data['token'] as String;
      await ApiClient.setToken(token);

      final user = User.fromJson(data['user']);
      return {'user': user, 'token': token};
    }

    throw Exception('Registration failed: ${res.body}');
  }

  Future<User> me() async {
    final res = await ApiClient.get('/auth/me', auth: true);
    if (res.statusCode == 200) {
      return User.fromJson(jsonDecode(res.body));
    }
    throw Exception('Failed to load profile');
  }

  Future<void> updateProfile({String? name, String? email}) async {
    final res = await ApiClient.put('/auth/me',
        auth: true, body: {'name': name, 'email': email});
    if (res.statusCode != 200) {
      throw Exception('Update profile failed');
    }
  }

  Future<void> logout() async {
    await ApiClient.post('/auth/logout', auth: true);
    await ApiClient.clearToken();
  }
}