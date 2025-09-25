import 'package:crop_track/common/widgets/custom_textfield.dart';
import 'package:crop_track/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/custom_indicator.dart';
import '../../../../../utils/app_color.dart';
import '../../../../../utils/dimensions.dart';
import '../../../../../utils/styles.dart';
import '../controller/empty_token_controller.dart';
import '../token_entry/screen/token_entry_screen.dart';


class EmptyTokenScreen extends StatelessWidget {
  final EmptyTokenController controller = Get.find();

  EmptyTokenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.tokenList.isEmpty) {
        controller.fetchTokens();
      }
    });
    return Scaffold(
      backgroundColor: AppColor.primaryBlue,
      appBar: AppBar(
        backgroundColor: AppColor.skyBlue,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: AppColor.navyBlue,size: Dimensions.backButtonSize,),
        ),
        title: Text(
            'Empty Token',
          style: kanitBold.copyWith(
            fontSize: Dimensions.fontSizeAppBarTitle,
            color: AppColor.navyBlue,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Dimensions.scaffoldPaddingSizeFourteen,
            vertical: Dimensions.scaffoldPaddingSizeFourteen,
          ),
          child: Column(
            children: [
              CustomTextField(
                controller: controller.searchController,
                hint: "Search Token No...",
                icon: Icons.search,
                iconColor: AppColor.navyBlue,
                textColor: AppColor.navyBlue.withOpacity(0.81),
                textSize: Dimensions.fontSizeTextLarge,
                enabledBorderColor: AppColor.navyBlue,
                focusedBorderColor: AppColor.navyBlue,
                errorBorderColor: AppColor.primaryRed,
                focusedErrorBorderColor: AppColor.primaryRed,
              ),
              SizedBox(height: 30),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: SpinKitPulse(
                        color: AppColor.skyBlue,
                        size: 50,
                      ),
                    );
                  } else if (controller.filteredTokenList.isEmpty) {
                    // No data
                    return Center(child: Text("No pending tokens found.", style: kanitRegular.copyWith(
                      fontSize: Dimensions.fontSizeTextLarge,
                      color: AppColor.navyBlue,
                    )));
                  } else {
                    return GridView.builder(
                      //padding: EdgeInsets.all(14),
                      itemCount: controller.filteredTokenList.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        childAspectRatio: 1.3
                      ),
                      itemBuilder: (context, index) {
                        final token = controller.filteredTokenList[index];
                        return GestureDetector(
                          onTap: () {
                            final tokenNo = token['token_no'];
                            Get.toNamed(RoutesName.tokenEntryScreen, arguments: {
                              'tokenNo': tokenNo,
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColor.skyBlue,
                             // border: Border.all(color: AppColor.navyBlue.withOpacity(0.4), width: 1.5),
                              borderRadius: BorderRadius.circular(12),
                              /*boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 2,
                                  blurRadius: 2,
                                ),
                              ],*/
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(Dimensions.paddingSizeTen),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset("assets/images/unregistered.png", height: 40, width: 40),
                                  SizedBox(height: 15),
                                  Text(
                                    'Token: ${token['token_no'] ?? 'N/A'}',
                                    style: kanitSemibold.copyWith(fontSize: Dimensions.fontSizeTextLarge,color: AppColor.navyBlue),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
