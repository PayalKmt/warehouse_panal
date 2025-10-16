import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:warehouse_panel/app/services/config/api_config.dart';

import '../getStorage/get_storage.dart';

class OnboardingApiService {
  final storage =StorageService();
  final String baseUrl;

  OnboardingApiService({required this.baseUrl});

  Future<Map<String, dynamic>> submitOnboarding(Map<String, dynamic> data) async {
    try {
      // Remove null values if any
      final cleanData = data..removeWhere((key, value) => value == null);

      final response = await http.post(
        Uri.parse('$baseUrl/onboardWarehouse'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(cleanData),
      );

      print("Onboarding API Response: ${response.body}");

      if (response.statusCode == 201 || response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final errorBody = jsonDecode(response.body);
        throw Exception(errorBody['message'] ??
            'Failed with status: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in submitOnboarding: $e');
      rethrow;
    }
  }

  Future<int> checkWarehouseExist(String phoneNumber) async {
    try {
      final url = '${ApiConfig.warehouseAuth}/?phoneNumber=$phoneNumber';

      final response = await http
          .get(Uri.parse(url), headers: {'Content-Type': 'application/json'})
          .timeout(const Duration(seconds: 8));
      //TODO Timeout add krna hai sare api mai atleast 10 seconds
      if (response.statusCode == 200) {
        final userData = jsonDecode(response.body);
        print(userData['userData']['userId']);
        await storage.saveWarehouseId(userData['userData']['userId']);
        return response.statusCode;
      } else {
        print("Something Went Wrong");
        return 400;
      }
    } catch (e) {
      print("❌ Error $e");
      return 400;
    }
  }

  Future<void> tokenReceive(String uid, String phoneNumber) async {
    final url = ApiConfig.otpTokenGeneration;

    // Data to send
    final Map<String, String> data = {
      'userId': uid,
      'userPhoneNumber': phoneNumber,
    };
    try {
      final response = await http
          .post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      )
          .timeout(Duration(seconds: 7));

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);

        storage.saveUserToken(responseData['token']);

        print("Token : ${storage.getUserToken()}");
      } else {
        // Error from backend
        print("Error: ${response.statusCode}");
        print(response.body);
      }
    } catch (e) {
      print("Error: $e");
    }
  }

}
