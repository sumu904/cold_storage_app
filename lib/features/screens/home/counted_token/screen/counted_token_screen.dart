import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/custom_textfield.dart';
import '../../../../../routes/routes_name.dart';
import '../../../../../utils/app_color.dart';
import '../../../../../utils/dimensions.dart';
import '../../../../../utils/styles.dart';
import '../controller/counted_token_controller.dart';

class CountedTokenScreen extends StatelessWidget {
  final CountedTokenController controller = Get.put(CountedTokenController());

  CountedTokenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryBlue,
      appBar: AppBar(
        backgroundColor: AppColor.skyBlue,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            color: AppColor.navyBlue,
            size: Dimensions.backButtonSize,
          ),
        ),
        title: Text(
          'Counted Token',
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
                      child: SpinKitPulse(color: AppColor.navyBlue),
                    );
                  } else if (controller.countedTokens.isEmpty) {
                    // No tokens loaded at all
                    return Center(
                      child: Text(
                        'No Counted Tokens Found',
                        style: kanitRegular.copyWith(
                          fontSize: Dimensions.fontSizeTextLarge,
                          color: AppColor.navyBlue,
                        ),
                      ),
                    );
                  }else {
                    // Show Grid of filtered tokens
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, // Adjust based on desired columns
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          childAspectRatio: 1.3 // Adjust aspect ratio as needed
                      ),
                      itemCount: controller.filteredTokens.length,
                      itemBuilder: (context, index) {
                        final token = controller.filteredTokens[index];

                        final tokenNo = token['token_no'] ?? 'N/A';
                        final xsack = token['xsack']?.toString() ?? '0';

                        return Container(
                          decoration: BoxDecoration(
                            color: AppColor.skyBlue,
                          /*  border: Border.all(
                              color: AppColor.navyBlue.withOpacity(0.4),
                              width: 1.5,
                            ),*/
                            borderRadius: BorderRadius.circular(12),
                            /*boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 5,
                              ),
                            ],*/
                          ),
                          padding:  EdgeInsets.all(Dimensions.paddingSizeTen),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/registered.png",
                                height: 40,
                                width: 40,
                              ),
                               SizedBox(height: 15),
                              Text(
                                'Token: $tokenNo',textAlign: TextAlign.center,
                                style: kanitSemibold.copyWith(
                                  fontSize: Dimensions.fontSizeTextLarge,
                                  color: AppColor.navyBlue,
                                ),
                              ),
                              Text(
                                'No of Sack: $xsack',
                                style: kanitSemibold.copyWith(
                                  fontSize: Dimensions.fontSizeTextMedium,
                                  color: AppColor.navyBlue.withOpacity(0.81),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
