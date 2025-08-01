import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:matri_station/utility/constant.dart';
import '../../models/my_profile_model.dart';

class MyProfileService {
  Future<MyProfileModel?> fetchMyProfile(String token) async {
    try {
      final url = Uri.parse('$baseURL/profile');
      final response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      print("📥 Status Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return MyProfileModel.fromJson(jsonData);
      } else {
        print("❌ Failed to load profile. Code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("❌ Exception occurred: $e");
      return null;
    }
  }
}
