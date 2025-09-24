import 'dart:io';
import 'package:crop_track/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'common/widgets/loading_cntroller.dart';
import 'features/HttpOverrides/http_overrides.dart';
import 'features/auth/controller/user_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(UserController());
  Get.put(LoadingController());

  HttpOverrides.global = MyHttpOverrides();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: AppRoutes.appRoutes(),
    );
  }
}