import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../../../utils/app_color.dart';
import '../../../../auth/controller/user_controller.dart';

class EmptyTokenController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final storage = const FlutterSecureStorage();

  var tokenList = <Map<String, dynamic>>[].obs;
  var filteredTokenList = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() {
      filterTokens(searchController.text);
    });
  }

  Future<void> fetchTokens() async {
    try {
      isLoading.value = true;
      String? accessToken = await storage.read(key: 'access_token');

      if (accessToken == null) {
        print("No access token found");
        return;
      }

      final response = await http.get(
        Uri.parse('http://45.114.85.149/api/ops/token/pending/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData['success'] == true) {
          tokenList.assignAll(
            List<Map<String, dynamic>>.from(jsonData['data']),
          );
          filteredTokenList.assignAll(tokenList);
        } else {
          tokenList.clear();
          filteredTokenList.clear();
        }
      }
      // ✅ Handle expired token (401)
      else if (response.statusCode == 401) {
        print("Access token expired. Attempting refresh...");
        final newAccessToken = await refreshToken();

        if (newAccessToken != null) {
          // Retry with new token
          await fetchTokens();
        } else {
          // Logout if refresh fails
          await logoutUser();
        }
      } else {
        tokenList.clear();
        filteredTokenList.clear();
        print("Unexpected error: ${response.statusCode}");
      }
    } catch (e) {
      tokenList.clear();
      filteredTokenList.clear();
      print("Error fetching tokens: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void filterTokens(String query) {
    if (query.isEmpty) {
      filteredTokenList.assignAll(tokenList);
    } else {
      filteredTokenList.assignAll(
        tokenList.where((token) {
          final tokenNo = token['token_no'];
          if (tokenNo == null) return false;
          return tokenNo.toString().toLowerCase().contains(query.toLowerCase());
        }).toList(),
      );
    }
  }

  Future<String?> refreshToken() async {
    try {
      final refreshToken = await storage.read(key: 'refresh_token');
      if (refreshToken == null) {
        print("No refresh token found.");
        return null;
      }

      final response = await http.post(
        Uri.parse('http://45.114.85.149/api/user/token/refresh/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'refresh': refreshToken}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final newAccess = data['access'];

        // ✅ Save new access token
        await storage.write(key: 'access_token', value: newAccess);
        print("Access token refreshed.");
        return newAccess;
      } else {
        print("Token refresh failed: ${response.body}");
        return null;
      }
    } catch (e) {
      print("Error refreshing token: $e");
      return null;
    }
  }

  Future<void> logoutUser() async {
    await storage.deleteAll();
    Get.offAllNamed('/login');
    Get.snackbar(
      "Session Expired",
      "Please log in again.",
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColor.primaryRed,
      colorText: AppColor.white,
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

/*class EmptyDolilController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  var tokenList = <Map<String, dynamic>>[].obs;
  var filteredTokenList = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    //fetchTokens();
    searchController.addListener(() {
      filterTokens(searchController.text);
    });
  }

  Future<void> fetchTokens() async {
    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse('http://45.114.85.149/api/ops/token/pending/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${Get.find<UserController>().user.value?.access}',
        },
      );
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData['success'] == true) {
          tokenList.assignAll(List<Map<String, dynamic>>.from(jsonData['data']));

          // ✅ Set filteredTokenList immediately after fetching
          filteredTokenList.assignAll(tokenList);
        } else {
          tokenList.clear();
          filteredTokenList.clear();
        }
      } else {
        tokenList.clear();
        filteredTokenList.clear();
      }
    } catch (e) {
      tokenList.clear();
      filteredTokenList.clear();
      print("Error fetching tokens: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void filterTokens(String query) {
    if (query.isEmpty) {
      filteredTokenList.assignAll(tokenList);
    } else {
      filteredTokenList.assignAll(
        tokenList.where((token) {
          final tokenNo = token['token_no'];
          if (tokenNo == null) return false;
          return tokenNo.toString().toLowerCase().contains(query.toLowerCase());
        }).toList(),
      );
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}*/
