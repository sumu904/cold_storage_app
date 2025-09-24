import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../const/const_values.dart';
import '../controller/user_controller.dart';
import 'model/user.dart';

class LoginApi {
  final String apiUrl = '$baseUrl/user/login/';
  final storage = const FlutterSecureStorage();

  Future<User?> login(String username, String password, BuildContext context) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'username': username,
          'password': password,
        }),
      );

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'OK' && data.containsKey('user')) {
          final userJson = data['user'];
          final accessToken = data['access'];
          final refreshToken = data['refresh'];

          // Save tokens securely
          await storage.write(key: 'access_token', value: accessToken);
          await storage.write(key: 'refresh_token', value: refreshToken);

          // Create user object
          final user = User.fromJson({
            ...userJson,
            'access': accessToken,
            'refresh': refreshToken,
          });

          // Store user in controller
          Get.find<UserController>().setUser(user);

          return user;
        } else {
          print("Login failed: ${data['message'] ?? 'Invalid response'}");
          return null;
        }
      } else {
        print("Login failed: Invalid credentials");
        return null;
      }
    } catch (error) {
      print("Error occurred during login: $error");
      return null;
    }
  }
}

/*class LoginApi {
  final String apiUrl = '$baseUrl/user/login/';

  Future<User?> login(String username, String password, BuildContext context) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'username': username,
          'password': password,
        }),
      );

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'OK' && data.containsKey('user')) {
          final userJson = data['user'];
          final user = User.fromJson({
            ...userJson,
            'access': data['access'],
            'refresh': data['refresh'],
          });

          Get.find<UserController>().setUser(user);
          return user;
        } else {
          print("Login failed: ${data['message'] ?? 'Invalid response'}");
          return null;
        }
      } else {
        print("Login failed: Invalid credentials");
        return null;
      }
    } catch (error) {
      print("Error occurred: $error");
      return null;
    }
  }
}*/
