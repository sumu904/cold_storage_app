import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../../utils/app_color.dart';

class CountedTokenController extends GetxController {
  final storage = const FlutterSecureStorage();

  final TextEditingController searchController = TextEditingController();

  var countedTokens = <Map<String, dynamic>>[].obs;
  var filteredTokens = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCountedTokens();

    searchController.addListener(() {
      filterTokens(searchController.text);
    });
  }

  Future<void> fetchCountedTokens() async {
    try {
      isLoading.value = true;
      String? accessToken = await storage.read(key: 'access_token');

      if (accessToken == null) {
        print("No access token found");
        return;
      }

      final response = await http.get(
        Uri.parse('http://45.114.85.149/api/ops/token/counted/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData['success'] == true) {
          final List<dynamic> tokenList = jsonData['data'] ?? [];
          final filteredList =
              tokenList
                  .where((item) => item['xstatus'] == 'Counted')
                  .map(
                    (item) => {
                      'token_no': item['token_no'],
                      'xsack': item['xsack'],
                    },
                  )
                  .toList();

          countedTokens.value = filteredList;

          // Optional: Reset search text on new fetch
          // searchController.text = '';

          // Filter tokens based on current search text (if any)
          filterTokens(searchController.text);
        } else {
          countedTokens.clear();
          filteredTokens.clear();
          print("API success false");
        }
      } else if (response.statusCode == 401) {
        print("Access token expired. Attempting refresh...");
        final newAccessToken = await refreshToken();

        if (newAccessToken != null) {
          await fetchCountedTokens();
        } else {
          await logoutUser();
        }
      } else {
        countedTokens.clear();
        filteredTokens.clear();
        print("Unexpected error: ${response.statusCode}");
      }
    } catch (e) {
      countedTokens.clear();
      filteredTokens.clear();
      print("Error fetching counted tokens: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void filterTokens(String query) {
    print('Filtering tokens with query: $query');

    if (query.isEmpty) {
      filteredTokens.assignAll(countedTokens);
      print('Query empty: filteredTokens length = ${filteredTokens.length}');
    } else {
      final filtered =
          countedTokens.where((token) {
            final tokenNo = token['token_no']?.toString().toLowerCase() ?? '';
            return tokenNo.contains(query.toLowerCase());
          }).toList();

      filteredTokens.assignAll(filtered);
      print('Filtered tokens count: ${filtered.length}');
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
