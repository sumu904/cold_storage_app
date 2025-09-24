import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/routes_name.dart';
import '../../../utils/app_color.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigateToLogin();
  }

  Future<void> navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 3), () {
      Get.toNamed(RoutesName.loginScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // make scaffold background transparent
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColor.primaryBlue, AppColor.skyBlue], // customize your gradient colors
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeFifteen,
                    vertical: Dimensions.paddingSizeForty,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/cold-storage.png',
                            height: 40,
                            width: 50,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Crop Track',
                            style: kanitBold.copyWith(
                              fontSize: Dimensions.fontSizeThirty,
                              color: AppColor.borderColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 50),
                      Text(
                        'The product is yours but our responsibility is to arrange for its safe storage.',
                        textAlign: TextAlign.center,
                        style: kanitSemibold.copyWith(
                          fontSize: Dimensions.fontSizeEighteen,
                          color: AppColor.navyBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/images/cool_crop2.png',
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

