import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = "https://backend-assh.onrender.com";

  // ✅ SIGNUP FUNCTION
  static Future<Map<String, dynamic>> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final url = Uri.parse("$baseUrl/signUp");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
          "role": role,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return data; // Contains { user, token }
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error["message"] ?? "Signup failed");
      }
    } catch (e) {
      throw Exception("Error during signup: $e");
    }
  }
}
