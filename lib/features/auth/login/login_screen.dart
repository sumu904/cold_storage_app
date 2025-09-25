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
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.3),
                BlendMode.darken,
              ),
              child: Image.asset(
                'assets/images/login_bg.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Dimensions.scaffoldPaddingSizeFourteen,
                vertical: Dimensions.paddingSizeForty,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/cold-storage.png',
                                  height: 30,
                                  width: 40,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Crop Track',
                                  style: kanitBold.copyWith(
                                    fontSize: Dimensions.fontSizeTitle,
                                    color: AppColor.skyBlue,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 60),

                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: Dimensions.paddingSizeEight,
                                vertical: Dimensions.paddingSizeFifteen,
                              ),
                              decoration: BoxDecoration(
                                color: AppColor.black.withOpacity(0.65),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    "Log In",
                                    style: kanitBold.copyWith(
                                      fontSize: Dimensions.fontSizeSubTitle,
                                      color: AppColor.skyBlue,
                                    ),
                                  ),
                                  SizedBox(height: 20),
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
                                        SizedBox(height: 10),
                                        CustomTextField(
                                          controller: loginController.passwordController,
                                          hint: "Password",
                                          textColor: AppColor.skyBlue,
                                          icon: Icons.lock,
                                          iconColor: AppColor.skyBlue,
                                          isPasswordField: true,
                                          hidePassword: loginController.hidePassword,
                                          validator: (value) {
                                            if (value == null || value.isEmpty) {
                                              return 'Password is required';
                                            } else if (value.length < 5) {
                                              return 'Password must be at least 5 characters long';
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
                              padding: EdgeInsets.symmetric(
                                horizontal: Dimensions.paddingSizeTen,
                              ),
                              child: Row(
                                children: [
                                  Obx(
                                        () => Checkbox(
                                      value: loginController.isChecked.value,
                                      onChanged: (value) {
                                        loginController.isChecked.value =
                                            value ?? false;
                                      },
                                      activeColor: AppColor.white,
                                      checkColor: AppColor.primaryRed,
                                      side: BorderSide(
                                        color: loginController.isChecked.value
                                            ? AppColor.primaryRed
                                            : AppColor.borderColor,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "Remember Me",
                                    style: kanitBold.copyWith(
                                      fontSize: Dimensions.fontSizeTextSmall,
                                      color: AppColor.skyBlue,
                                    ),
                                  ),
                                  Spacer(),
                                  TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      "Forgot Password?",
                                      style: kanitBold.copyWith(
                                        fontSize: Dimensions.fontSizeTextSmall,
                                        color: AppColor.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            Obx(
                                  () => loginController.isLoading.value
                                  ? Center(
                                child: SpinKitPulse(
                                  color: AppColor.skyBlue,
                                ),
                              )
                                  : CustomButton(
                                height: 40,
                                width: double.infinity,
                                color: AppColor.skyBlue,
                                text: "Log In",
                                textSize: Dimensions.fontSizeTextMedium,
                                onTap: () {
                                  if (_formKey.currentState!.validate()) {
                                    loginController.login();
                                    loginController.saveCredentials();
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}


