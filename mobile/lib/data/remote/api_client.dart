import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'auth_service.dart';

class ApiClient {
  final AuthService _authService;
  ApiClient(this._authService);

  String get _baseUrl => dotenv.env['API_BASE_URL'] ?? 'http://10.0.2.2:5000';

  Future<Map<String, String>> _headers() async {
    final token = await _authService.getIdToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse('$_baseUrl$path'),
      headers: await _headers(),
      body: jsonEncode(body),
    );
    if (res.statusCode >= 400) throw Exception('Request failed: ${res.body}');
    return jsonDecode(res.body);
  }

  Future<dynamic> get(String path) async {
    final res = await http.get(Uri.parse('$_baseUrl$path'), headers: await _headers());
    if (res.statusCode >= 400) throw Exception('Request failed: ${res.body}');
    return jsonDecode(res.body);
  }
}