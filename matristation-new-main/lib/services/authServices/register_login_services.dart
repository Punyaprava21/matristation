import 'dart:convert';
import 'package:matri_station/utility/constant.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  Future<Map<String, dynamic>> registerUser(Map<String, String> body) async {
    try {
      final url = Uri.parse("$baseURL/register");
      print("📤 Sending POST to: $url");
      print("📦 Body: $body");

      final response = await http.post(url, body: body);

      print("📥 Response Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        return {
          'status': 'error',
          'message': 'Server Error: ${response.statusCode}',
        };
      }
    } catch (e) {
      print("❌ Exception during registerUser: $e");
      return {
        'status': 'error',
        'message': 'Something went wrong. Please try again later.',
        'error': e.toString(),
      };
    }
  }

  Future<Map<String, dynamic>> login(Map<String, String> body) async {
    try {
      final url = Uri.parse("$baseURL/login");
      final response = await http.post(url, body: body);
      print("📤 Sending login POST to: $url");
      print("📦 Body: $body");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        return {
          'success': true,
          ...decoded,
        };
      } else {
        final decoded = json.decode(response.body);
        return {
          'success': false,
          'message': decoded['message'] ?? 'Login failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Exception occurred',
        'error': e.toString(),
      };
    }
  }




  static Future<Map<String, dynamic>> resendOtp(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseURL/resend-otp'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
        }),
      );

      print('Resend OTP Response Status: ${response.statusCode}');
      print('Resend OTP Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'message': data['message'] ?? 'OTP sent successfully',
          'data': data,
        };
      } else {
        final errorData = jsonDecode(response.body);
        return {
          'success': false,
          'message': errorData['message'] ?? 'Failed to send OTP',
          'error': errorData,
        };
      }
    } catch (e) {
      print('Resend OTP Error: $e');
      return {
        'success': false,
        'message': 'Network error. Please check your connection.',
        'error': e.toString(),
      };
    }
  }

  static Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    try {
      final response = await http.post(
        Uri.parse('$baseURL/verify-otp'), // Assuming this endpoint exists
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'email_otp': otp,
        }),
      );

      print('Verify OTP Response Status: ${response.statusCode}');
      print('Verify OTP Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'message': data['message'] ?? 'OTP verified successfully',
          'data': data,
          'token': data['token'], // If API returns token
          'user': data['user'], // If API returns user data
        };
      } else {
        final errorData = jsonDecode(response.body);
        return {
          'success': false,
          'message': errorData['message'] ?? 'Invalid OTP',
          'error': errorData,
        };
      }
    } catch (e) {
      print('Verify OTP Error: $e');
      return {
        'success': false,
        'message': 'Network error. Please check your connection.',
        'error': e.toString(),
      };
    }
  }

}
