import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://suicide-metrics-backend.onrender.com'; // Replace with your server URL
  
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
    required String userType,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/login/'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email,
          'password': password,
          'user_type': _convertUserType(userType),
        }),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['email']?[0] ?? errorData['password']?[0] ?? 'Login failed');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  static Future<Map<String, dynamic>> register({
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
      final response = await http.post(
        Uri.parse('$baseUrl/api/register/'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'first_name': fullName, // Backend will split this
          'email': email,
          'password': password,
          'confirm_password': confirmPassword,
          'user_type': _convertUserType(userType),
          'staff_id': staffId,
          'department': department,
          'role': role,
          'phone_number': phoneNumber,
          'username': email, // Using email as username
        }),
      );

      if (response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        final errorData = json.decode(response.body);
        // Handle specific field errors
        final errorMessage = _parseRegistrationErrors(errorData);
        throw Exception(errorMessage);
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/forgot-password/'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email}),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to send reset instructions');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  static String _parseRegistrationErrors(Map<String, dynamic> errorData) {
    if (errorData.containsKey('email')) {
      return errorData['email'][0];
    } else if (errorData.containsKey('staff_id')) {
      return errorData['staff_id'][0];
    } else if (errorData.containsKey('password')) {
      return errorData['password'][0];
    } else if (errorData.containsKey('confirm_password')) {
      return errorData['confirm_password'][0];
    } else {
      return 'Registration failed. Please check your information.';
    }
  }

  static String _convertUserType(String uiUserType) {
    switch (uiUserType) {
      case 'University Staff':
        return 'university_staff';
      case 'Mental Health Professional':
        return 'mental_health_professional';
      case 'Administrator':
        return 'administrator';
      case 'Student Counselor':
        return 'student_counselor';
      case 'Faculty Member':
        return 'faculty_member';
      default:
        return 'university_staff';
    }
  }
}