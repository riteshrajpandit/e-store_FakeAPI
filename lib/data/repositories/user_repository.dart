import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../../core/utils/logger.dart';
import '../models/user_model.dart';

/// Repository for handling user-related API calls
class UserRepository {
  final http.Client _client;

  UserRepository({http.Client? client}) : _client = client ?? http.Client();

  /// Fetch all users
  Future<List<UserModel>> fetchUsers() async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(ApiConstants.users));
      Logger.info('Fetching users from: $url');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        final users = jsonData
            .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
            .toList();

        Logger.info('Successfully fetched ${users.length} users');
        return users;
      } else {
        Logger.error('Failed to fetch users. Status: ${response.statusCode}');
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error fetching users', error: e);
      throw Exception('Error fetching users: $e');
    }
  }

  /// Fetch a single user by ID
  Future<UserModel> fetchUserById(int id) async {
    try {
      final url = Uri.parse(ApiConstants.getUserById(id));
      Logger.info('Fetching user with ID: $id');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return UserModel.fromJson(jsonData as Map<String, dynamic>);
      } else {
        throw Exception('Failed to load user: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error fetching user by ID', error: e);
      throw Exception('Error fetching user: $e');
    }
  }

  /// Create a new user
  Future<UserModel> createUser(UserModel user) async {
    try {
      final url = Uri.parse(ApiConstants.getFullUrl(ApiConstants.users));
      Logger.info('Creating new user: ${user.username}');

      final response = await _client.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(user.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final jsonData = json.decode(response.body);
        Logger.info('User created successfully');
        return UserModel.fromJson(jsonData as Map<String, dynamic>);
      } else {
        throw Exception('Failed to create user: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error creating user', error: e);
      throw Exception('Error creating user: $e');
    }
  }

  /// Update an existing user
  Future<UserModel> updateUser(int id, UserModel user) async {
    try {
      final url = Uri.parse(ApiConstants.getUserById(id));
      Logger.info('Updating user with ID: $id');

      final response = await _client.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        Logger.info('User updated successfully');
        return UserModel.fromJson(jsonData as Map<String, dynamic>);
      } else {
        throw Exception('Failed to update user: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error updating user', error: e);
      throw Exception('Error updating user: $e');
    }
  }

  /// Delete a user
  Future<void> deleteUser(int id) async {
    try {
      final url = Uri.parse(ApiConstants.getUserById(id));
      Logger.info('Deleting user with ID: $id');

      final response = await _client.delete(url);

      if (response.statusCode == 200) {
        Logger.info('User deleted successfully');
      } else {
        throw Exception('Failed to delete user: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Error deleting user', error: e);
      throw Exception('Error deleting user: $e');
    }
  }

  /// Dispose the HTTP client
  void dispose() {
    _client.close();
  }
}
