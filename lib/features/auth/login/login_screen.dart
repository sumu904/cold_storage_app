import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../common/widgets/custom_button.dart' show CustomButton;
import '../../../common/widgets/custom_indicator.dart';
import '../../../common/widgets/custom_textfield.dart';
import '../../../utils/app_color.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/styles.dart';
import '../controller/login_controller.dart';

class LoginScreen extends StatelessWidget {
  final LoginController loginController = Get.put(LoginController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children: [
      // Background Image
      Positioned.fill(
      child: ColorFiltered(
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.3), // Opacity and tint color
          BlendMode.darken, // Choose your blend mode
        ),
        child: Image.asset(
          'assets/images/login_bg.jpeg',
          fit: BoxFit.cover,
        ),
      ),
    ),
      SafeArea(child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeFifteen,vertical: Dimensions.paddingSizeForty),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/cold-storage.png',height: 40,width: 50,),
                SizedBox(width: 10,),
                Text(
                  'Crop Track',
                  style: kanitBold.copyWith(
                    fontSize: Dimensions.fontSizeThirty,
                    color: AppColor.skyBlue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 60),
            Container(
              padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeEight,vertical: Dimensions.paddingSizeFifteen),
              decoration: BoxDecoration(
                color: AppColor.black.withOpacity(0.65),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    "Log In",
                    style: kanitBold.copyWith(
                      fontSize: Dimensions.fontSizeTwentyFour,
                      color: AppColor.skyBlue,
                    ),
                  ),
                  SizedBox(height: 20,),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        CustomTextField(
                          controller: loginController.userNameController,
                          hint: "User name",
                          icon: Icons.person,
                          textColor: AppColor.skyBlue,
                          iconColor: AppColor.skyBlue,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Username is required';
                            } else if (value.length < 3) {
                              return 'Username must be at least 3 characters long';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 8),
                        CustomTextField(
                          controller: loginController.passwordController,
                          hint: "Password",
                          textColor: AppColor.skyBlue,
                          icon: Icons.lock,
                          iconColor: AppColor.skyBlue,
                          isPasswordField: true,
                          hidePassword: loginController.hidePassword, // Use reactive variable
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Password is required';
                            } else if (value.length < 5) {
                              return 'Password must be at least 6 characters long';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeTen),
              child: Row(
                children: [
                  Obx(() => Checkbox(
                    value: loginController.isChecked.value,
                    onChanged: (value) {
                      loginController.isChecked.value = value ?? false;
                    },
                    activeColor: AppColor.white,
                    checkColor: AppColor.primaryRed,
                    side: BorderSide(
                      color: loginController.isChecked.value
                          ? AppColor.primaryRed
                          : AppColor.borderColor,
                      width: 2,
                    ),
                  )),
                  Text("Remember Me",
                      style: kanitBold.copyWith(
                          fontSize: Dimensions.fontSizeFourteen,
                          color: AppColor.skyBlue)),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot Password?",
                      style: kanitBold.copyWith(
                          fontSize: Dimensions.fontSizeFourteen,
                          color: AppColor.green),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Obx(() => loginController.isLoading.value
                ? Center(
              child: SpinKitPulse(color: AppColor.skyBlue,),
            )
                : CustomButton(
              height: 45,
              width: 380,
              color: AppColor.skyBlue,
              text: "Log In",
              textSize: Dimensions.fontSizeThirteen,
              onTap: () {
                if (_formKey.currentState!.validate()) {
                  // If the form is valid, proceed with login
                  loginController.login();
                  loginController.saveCredentials();
                }
              },
            )),

          ],
        ),
      )),
    ]));
  }
}
