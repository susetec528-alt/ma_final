// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:login_mobile/flutter_secure_storage.dart' show FlutterSecureStorage;

class ApiClient {
  // TODO: change IP for Android emulator if needed.
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  static final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static Future<String?> getToken() async {
    return _storage.read(key: 'token');
  }

  static Future<void> setToken(String token) async {
    await _storage.write(key: 'token', value: token);
  }

  static Future<void> clearToken() async {
    await _storage.delete(key: 'token');
  }

  static Future<http.Response> get(
    String path, {
    Map<String, String>? params,
    bool auth = false,
  }) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: params);
    final headers = await _headers(auth: auth);
    return http.get(uri, headers: headers);
  }

  static Future<http.Response> post(
    String path, {
    Map<String, dynamic>? body,
    bool auth = false,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final headers = await _headers(auth: auth);
    return http.post(uri, headers: headers, body: jsonEncode(body ?? {}));
  }

  static Future<http.Response> put(
    String path, {
    Map<String, dynamic>? body,
    bool auth = false,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final headers = await _headers(auth: auth);
    return http.put(uri, headers: headers, body: jsonEncode(body ?? {}));
  }

  static Future<Map<String, String>> _headers({bool auth = false}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (auth) {
      final token = await getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }
}