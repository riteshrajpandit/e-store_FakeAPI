import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../../core/utils/logger.dart';
import '../models/auth_model.dart';

/// Repository for handling authentication-related API calls
class AuthRepository {
  final http.Client _client;

  AuthRepository({http.Client? client}) : _client = client ?? http.Client();

  /// Login user with username and password
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(ApiConstants.login));
      Logger.info('Attempting login for user: ${request.username}');

      final response = await _client.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(request.toJson()),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        Logger.info('Login successful');
        return LoginResponse.fromJson(jsonData as Map<String, dynamic>);
      } else {
        Logger.error('Login failed. Status: ${response.statusCode}');
        throw Exception('Login failed: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error during login', error: e);
      throw Exception('Error during login: $e');
    }
  }

  /// Dispose the HTTP client
  void dispose() {
    _client.close();
  }
}
