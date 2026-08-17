import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // Use 127.0.0.1 if running on Chrome/Web. 
  // IMPORTANT: If you test on an Android emulator later, change this to 10.0.2.2
  final String baseUrl = 'http://127.0.0.1:8000/api'; 

  Future<String?> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['token']; // Success! Returns the token.
      } else {
        print('Login failed: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error during login: $e');
      return null;
    }
  }

  Future<String?> signup(String username, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/signup/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return data['token']; // Success! Returns the token.
      } else {
        print('Signup failed: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error during signup: $e');
      return null;
    }
  }
}
