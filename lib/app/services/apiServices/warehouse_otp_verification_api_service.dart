import 'dart:convert';
import 'package:http/http.dart' as http;

class Fast2SmsService {
  final String _baseUrl = 'https://www.fast2sms.com/dev/bulkV2';
  final String apiKey;

  Fast2SmsService({ required this.apiKey });

  Future<Map<String, dynamic>> sendOtpSms({
    required String variablesValues,
    required String numbers,
    String route = 'otp',
  }) async {
    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'authorization': apiKey,
      'variables_values': variablesValues,
      'route': route,
      'numbers': numbers,
    });

    final response = await http.get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    print('Fast2SMS Response: ${response.statusCode} ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        'Failed to send SMS. Status: ${response.statusCode}, Body: ${response.body}',
      );
    }
  }
}
