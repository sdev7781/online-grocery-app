
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:online_grocery_app/core/network/api_constants.dart';

class RegisterRepo {
  Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String password,
    required String mobile,
    required String gender,
  }) async {
    try {
      final response = await http
          .post(
        Uri.parse(ApiConstants.registerUri),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'mobile': mobile,
          'gender': gender.toLowerCase(),
        }),
      )
          .timeout(const Duration(seconds: 30));

      final Map<String, dynamic> data =
      jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 ||
          response.statusCode == 201) {
        final token = data['token'];

        if (token == null || token.toString().isEmpty) {
          throw Exception('Authentication token not received.');
        }

        final prefs = await SharedPreferences.getInstance();

        await prefs.setString('jwt_token', token.toString());

        return data;
      }

      throw Exception(
        data['message'] ??
            data['error'] ??
            'Registration failed. Please try again.',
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
