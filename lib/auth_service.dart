import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  static const String _tokenKey = 'auth_token';
  static const String _userDataKey = 'user_data';

  Future<bool> login({
    required String email,
    required String password,
    required String userType,
  }) async {
    try {
      final response = await ApiService.login(
        email: email,
        password: password,
        userType: userType,
      );

      // Store token and user data
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, response['token']);
      await prefs.setString(_userDataKey, json.encode(response['user']));

      return true;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    required String userType,
    required String staffId,
    required String department,
    required String role,
    required String phoneNumber,
  }) async {
    try {
      final response = await ApiService.register(
        fullName: fullName,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        userType: userType,
        staffId: staffId,
        department: department,
        role: role,
        phoneNumber: phoneNumber,
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    // You might want to call logout API here
    await prefs.remove(_tokenKey);
    await prefs.remove(_userDataKey);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<Map<String, dynamic>?> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userDataString = prefs.getString(_userDataKey);
    if (userDataString != null) {
      return json.decode(userDataString);
    }
    return null;
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }
}