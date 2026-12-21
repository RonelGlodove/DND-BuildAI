import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'api_service.dart';

class AuthService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? contactNumber,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiService.baseURL}/register'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'contact_number': contactNumber,
        'role': 'client',
      }),
    );

    final data = _decodeResponse(response);

    if (response.statusCode == 201 || response.statusCode == 200) {
      if (data == null) {
        return {
          'success': false,
          'message': 'Registration returned an invalid server response.',
        };
      }

      return {'success': true, 'data': data};
    }

    return {
      'success': false,
      'message': data == null
          ? 'Registration failed. The server returned an invalid response.'
          : _responseMessage(data, 'Registration failed.'),
      'errors': data?['errors'],
    };
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiService.baseURL}/login'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = _decodeResponse(response);

    if (response.statusCode == 200) {
      if (data == null) {
        return {
          'success': false,
          'message': 'Login returned an invalid server response.',
        };
      }

      final responseData = data['data'];
      final token =
          data['token'] ??
          (responseData is Map<String, dynamic> ? responseData['token'] : null);
      if (token is! String || token.isEmpty) {
        return {
          'success': false,
          'message': 'Login response did not contain an authentication token.',
        };
      }

      await _storage.write(key: 'auth_token', value: token);

      return {'success': true, 'data': data};
    }

    return {
      'success': false,
      'message': data == null
          ? 'Login failed. The server returned an invalid response.'
          : _responseMessage(data, 'Login failed.'),
      'errors': data?['errors'],
    };
  }

  static Future<bool> logout() async {
    final token = await _storage.read(key: 'auth_token');

    if (token == null) return false;

    final response = await http.post(
      Uri.parse('${ApiService.baseURL}/logout'),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      await _storage.delete(key: 'auth_token');
      return true;
    }

    return false;
  }

  static Future<Map<String, dynamic>?> getUser() async {
    final token = await _storage.read(key: 'auth_token');

    if (token == null) return null;

    final response = await http.get(
      Uri.parse('${ApiService.baseURL}/user'),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return _decodeResponse(response);
    }

    return null;
  }

  static Future<String?> getToken() async {
    return _storage.read(key: 'auth_token');
  }

  static Map<String, dynamic>? _decodeResponse(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) return decoded;
    } on FormatException {
      return null;
    }

    return null;
  }

  static String _responseMessage(Map<String, dynamic> data, String fallback) {
    final message = data['message'];
    return message is String && message.isNotEmpty ? message : fallback;
  }
}
