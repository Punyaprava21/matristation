import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:matri_station/utility/constant.dart';

import '../../models/partner_preference_model.dart';
import '../token_helper.dart';

class ProfileApiService {

  static Future<Map<String, dynamic>> submitProfile({
    required Map<String, dynamic> body,
    required String token,
  }) async {
    final url = Uri.parse("$baseURL/profile/user-details");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token", // 👈 add token here
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      print("✅ API Success: $json");
      return json;
    } else {
      print("❌ API Error: ${response.statusCode}");
      print("❌ API Error: ${response.body}");
      throw Exception("Failed to submit profile");
    }
  }









  Future<Map<String, dynamic>> savePartnerPreference(
      Map<String, dynamic> data) async {
    final url = Uri.parse('$baseURL/profile/partner-preferences');
    final token = await TokenHelper.getToken();
    print('the partner token is $token');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(data),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final responseData = jsonDecode(response.body);
      return {
        'message': responseData['message'],
        'completion': responseData['completion_percentage'],
        'preference': PartnerPreference.fromJson(responseData['partner_preferences']),
      };
    } else {
      print('Failed to save partner preferences: ${response.body}');
      throw Exception('Failed to save partner preferences: ${response.body}');
    }
  }
}
