import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiClient {
  static Future<Map<String, dynamic>> post(
      String url, Map<String, dynamic> body) async {
    try {
      final response = await http
          .post(Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body))
          .timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body);
      if (response.statusCode == 200) return data;
      throw data['message'] ?? 'Something went wrong';
    } on SocketException {
      throw 'No internet connection';
    } on HttpException {
      throw 'Server error occurred';
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> get(String url) async {
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw 'Failed to load data (${response.statusCode})';
    } on SocketException {
      throw 'No internet connection';
    } catch (e) {
      rethrow;
    }
  }
}