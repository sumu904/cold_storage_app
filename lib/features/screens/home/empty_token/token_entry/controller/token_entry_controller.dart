import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../../../../const/const_values.dart';
import '../../../../../../utils/app_color.dart';

class TokenEntryController extends GetxController {
  final TextEditingController noOfBags = TextEditingController();
  final storage = const FlutterSecureStorage();

  var isLoading = false.obs;

  Future<bool> updateSackCount(String tokenNo) async {
    final payload = {"xsack": int.tryParse(noOfBags.text) ?? 0};

    try {
      isLoading.value = true;

      String? accessToken = await storage.read(key: 'access_token');
      if (accessToken == null) {
        Get.snackbar("Error", "No access token found. Please login again.");
        return false;
      }

      var response = await http.put(
        Uri.parse('$baseUrl/ops/token/sack_input/$tokenNo/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: jsonEncode(payload),
      );

      // 🔄 If token expired, try to refresh
      if (response.statusCode == 401) {
        final refreshed = await _refreshToken();
        if (refreshed) {
          // Retry request with new token
          accessToken = await storage.read(key: 'access_token');
          response = await http.put(
            Uri.parse('$baseUrl/ops/token/sack_input/$tokenNo/'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $accessToken',
            },
            body: jsonEncode(payload),
          );
        } else {
          return false;
        }
      }

      if (response.statusCode == 200) {
        Get.snackbar(
          "Success",
          "Token updated successfully",
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppColor.seaGreen,
          colorText: AppColor.white,
        );
        return true;
      } else {
        Get.snackbar(
          "Failed",
          "Update failed: ${response.body}",
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppColor.primaryRed,
          colorText: AppColor.white,
        );
        return false;
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColor.primaryRed,
        colorText: AppColor.white,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // 🔁 Refresh token function
  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await storage.read(key: 'refresh_token');
      if (refreshToken == null) {
        Get.snackbar("Session Expired", "Please login again.");
        Get.offAllNamed('/login');
        return false;
      }

      final response = await http.post(
        Uri.parse('$baseUrl/user/token/refresh/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'refresh': refreshToken}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final newAccess = data['access'];
        await storage.write(key: 'access_token', value: newAccess);
        return true;
      } else {
        Get.snackbar("Session Expired", "Please login again.");
        await storage.deleteAll();
        Get.offAllNamed('/login');
        return false;
      }
    } catch (e) {
      print("Token refresh error: $e");
      Get.snackbar("Error", "Failed to refresh token. Please login again.");
      Get.offAllNamed('/login');
      return false;
    }
  }
}

/*class TokenEntryController extends GetxController {
  final TextEditingController noOfBags = TextEditingController();
  var isLoading = false.obs;

  Future<bool> updateSackCount(String tokenNo) async {
    final payload = {
      "xsack": int.tryParse(noOfBags.text) ?? 0,
    };

    try {
      final response = await http.put(
        Uri.parse('$baseUrl/ops/token/sack_input/$tokenNo/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${Get.find<UserController>().user.value?.access}', // make sure this is set
        },
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200) {
        Get.snackbar("Success", "Token updated successfully");
        return true;
      } else {
        Get.snackbar("Failed", "Update failed: ${response.body}");
        return false;
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
      return false;
    }
  }
}*/

/*
class TokenEntryController extends GetxController {
  // Rx variables
  var token = ''.obs;
  var srList = RxnString();
  RxList<String> srLists = <String>[].obs;
  var isLoading = false.obs;

  Future<void> fetchSRList() async {
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse('${baseUrl}/SRNumber'),
        headers: {
          'Content-Type': 'application/json',
          // If your API requires token, add:
          // 'Authorization': 'Bearer ${token.value}',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final List<String> filteredSRs = data
            .where((e) => e['isActive'] == true)
            .map<String>((e) => e['farmerSR'].toString())
            .toSet() // remove duplicates
            .toList();

        srLists.assignAll(filteredSRs);
      } else {
        Get.snackbar('Error', 'Failed to fetch SRs: ${response.statusCode}');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
    } finally {
      isLoading.value = false;
    }
  }
  final TextEditingController noOfBags = TextEditingController();

  // Save token to memory
  void saveToken(String newToken) {
    token.value = newToken;
    // Optionally store in local storage
    // GetStorage().write('authToken', newToken);
  }

  // Clear token
  void clearToken() {
    token.value = '';
    // GetStorage().remove('authToken');
  }

  // Simulate a token entry or retrieval process
  Future<void> submitToken() async {
    isLoading.value = true;
    await Future.delayed(Duration(milliseconds: 50)); // Simulate network delay

    if (srList.value == null || srList.value!.isEmpty) {
      Get.snackbar('Error', 'Please select a valid SR number');
      isLoading.value = false;
      return;
    }

    if (noOfBags.text.isEmpty || int.tryParse(noOfBags.text) == null) {
      Get.snackbar('Error', 'Please enter a valid number of bags');
      isLoading.value = false;
      return;
    }

    final payload = {
      "farmerSR": srList.value,
      "itemType": "",
      "itemBagAmount": int.parse(noOfBags.text),
      "entryUser": "",
    };

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}/FarmerToken'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar('Success', 'Token submitted successfully');
        print("Response OK, showing dialog...");

        Get.dialog(
          Center(
            child: Container(
              width: 250,
              height: 250,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Lottie.asset(
                'assets/animations/success.json',
                repeat: false,
                onLoaded: (composition) async {
                  // Wait for animation to finish
                  await Future.delayed(composition.duration);

                  // Safely close the dialog
                  if (Get.isDialogOpen ?? false) {
                    Navigator.of(Get.context!).pop(); // or use Get.back()
                  }

                  // Optional: navigate or perform actions after animation
                  Future.delayed(const Duration(milliseconds: 25), () {
                    Get.toNamed(RoutesName.emptyDolilScreen);
                  });
                },
              ),
            ),
          ),
          barrierDismissible: true,
        );
        noOfBags.clear();
        srList.value = null;
      } else {
        Get.snackbar('Error', 'Submission failed: ${response.body}');
      }
    } catch (e) {
      print("Exception caught: $e");
      Get.snackbar('Error', 'Something went wrong: $e');
    }

    finally {
      isLoading.value = false;
    }
  }
}*/
