
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:online_grocery_app/core/network/api_constants.dart';

class LoginRepo {
  Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http
          .post(
        Uri.parse(ApiConstants.loginUri),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'identifier': email,
          'password': password,
        }),
      )
          .timeout(const Duration(seconds: 30));

      final Map<String, dynamic> data =
      jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final token = data['token'];

        if (token == null || token.toString().isEmpty) {
          throw Exception('Authentication token not received.');
        }

        final prefs = await SharedPreferences.getInstance();

        await prefs.setString('jwt_token', token.toString());

        if (data['userId'] != null) {
          await prefs.setString(
            'user_id',
            data['userId'].toString(),
          );
        }

        return data;
      }

      throw Exception(
        data['message'] ??
            data['error'] ??
            'Invalid email or password.',
      );
    } on TimeoutException {
      throw Exception('Request timed out. Please try again.');
    } on SocketException {
      throw Exception('No internet connection.');
    } on FormatException {
      throw Exception('Invalid response received from server.');
    }
  }
}
