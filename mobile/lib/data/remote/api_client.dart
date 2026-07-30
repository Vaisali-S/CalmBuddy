import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'auth_service.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiClient {
  final AuthService _authService;
  ApiClient(this._authService);

  String get _baseUrl {
    try {
      final configured = dotenv.env['API_BASE_URL']?.trim();
      if (configured != null && configured.isNotEmpty) return configured;
    } catch (_) {
      // dotenv is optional for demonstrable builds.
    }
    return kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';
  }

  Future<Map<String, String>> _headers() async {
    final token = await _authService.getIdToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl$path'),
        headers: await _headers(),
        body: jsonEncode(body),
      ).timeout(const Duration(seconds: 15));
      return _decode(res);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('CalmBuddy services are unavailable. Please try again.');
    }
  }

  Future<dynamic> get(String path) async {
    try {
      final res = await http
          .get(Uri.parse('$_baseUrl$path'), headers: await _headers())
          .timeout(const Duration(seconds: 15));
      return _decode(res);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('CalmBuddy services are unavailable. Please try again.');
    }
  }

  dynamic _decode(http.Response res) {
    dynamic payload;
    if (res.body.trim().isNotEmpty) {
      try {
        payload = jsonDecode(res.body);
      } catch (_) {
        throw ApiException('The server returned an unreadable response.', statusCode: res.statusCode);
      }
    }

    if (res.statusCode >= 400) {
      final message = payload is Map<String, dynamic>
          ? payload['error']?.toString() ?? payload['message']?.toString()
          : null;
      throw ApiException(message ?? 'Request failed. Please try again.', statusCode: res.statusCode);
    }
    return payload;
  }
}
