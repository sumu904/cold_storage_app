import 'package:crop_track/features/screens/home/empty_token/controller/empty_token_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import '../../../../../../common/widgets/custom_button.dart';
import '../../../../../../common/widgets/custom_indicator.dart';
import '../../../../../../common/widgets/loading_cntroller.dart';
import '../../../../../../routes/routes_name.dart';
import '../../../../../../utils/app_color.dart';
import '../../../../../../utils/dimensions.dart';
import '../../../../../../utils/styles.dart';
import '../../screen/empty_token_screen.dart';
import '../controller/token_entry_controller.dart';

class TokenEntryScreen extends StatelessWidget {
  final TokenEntryController tokenController = Get.put(TokenEntryController());
  final loadingController = Get.find<LoadingController>();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final String tokenNo;

  TokenEntryScreen({super.key}) {
    final args = Get.arguments;
    tokenNo = args != null && args['tokenNo'] != null ? args['tokenNo'] : 'No Token';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryBlue,
      appBar: AppBar(
        backgroundColor: AppColor.skyBlue,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: AppColor.navyBlue,size: Dimensions.backButtonSize,),
        ),
        title: Text(
          'Token Entry',
          style: kanitBold.copyWith(
            fontSize: Dimensions.fontSizeAppBarTitle,
            color: AppColor.navyBlue,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.scaffoldPaddingSizeFourteen,
          vertical: Dimensions.scaffoldPaddingSizeTwenty,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.containerPaddingSizeFourteen,
                  vertical: Dimensions.containerPaddingSizeFourteen,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: AppColor.skyBlue.withOpacity(0.6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Token No: $tokenNo',
                      style: kanitSemibold.copyWith(
                        fontSize: Dimensions.fontSizeTextLarge,
                        color: AppColor.navyBlue,
                      ),
                    ),
                    SizedBox(height: 10),
                    buildTextField(
                      "No of Sack",
                      tokenController.noOfBags,
                      required: true,
                      isNumeric: true,
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: Obx(() => loadingController.isCreatingTrip.value
                          ? SpinKitPulse(color: AppColor.navyBlue)
                          : CustomButton(
                        text: "Submit Token",
                        textSize: Dimensions.fontSizeTextMedium,
                        color: AppColor.navyBlue,
                        textColor: AppColor.white,
                        width: 150,
                        height: 40,
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            Get.dialog(
                              AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                backgroundColor: AppColor.mintGreenBG,
                                title: Center(
                                  child: Text(
                                    "Entry Confirmation",
                                    style: kanitBold.copyWith(
                                      fontSize: Dimensions.fontSizeHeader,
                                      color: AppColor.navyBlue,
                                    ),
                                  ),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Token No: $tokenNo",
                                      style: kanitSemibold.copyWith(
                                        fontSize: Dimensions.fontSizeTextLarge,
                                        color: AppColor.grey3,
                                      ),
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      "No of Sack: ${tokenController.noOfBags.text}",
                                      style: kanitSemibold.copyWith(
                                        fontSize: Dimensions.fontSizeTextLarge,
                                        color: AppColor.grey3,
                                      ),
                                    ),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Get.back(),
                                    child: Text("Cancel",
                                        style: kanitBold.copyWith(
                                            fontSize: Dimensions.fontSizeTextSmall,
                                            color: AppColor.primaryRed)),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      // Close the dialog first
                                      Get.back();

                                      // Wait a short moment to ensure the dialog is closed before navigation
                                      await Future.delayed(const Duration(milliseconds: 200));

                                      await loadingController.runWithLoader(
                                        loader: loadingController.isCreatingTrip,
                                        action: () async {
                                          final success = await tokenController.updateSackCount(tokenNo);

                                          if (success) {
                                            final emptyDolilController = Get.find<EmptyTokenController>();
                                            await emptyDolilController.fetchTokens();

                                            Get.until((route) => route.settings.name == RoutesName.emptyTokenScreen);
                                          }
                                        },
                                      );

                                    },
                                    child: Text(
                                      "Confirm",
                                      style: kanitBold.copyWith(
                                        fontSize: Dimensions.fontSizeTextSmall,
                                        color: AppColor.navyBlue,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          }
                        },
                      )),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


Widget buildTextField(String label,
    TextEditingController controller, {
      bool required = false,
      bool isNumeric = false,
      bool isLabel = false,
      bool isDefault = false,
    }) {
  if (isDefault && controller.text.isEmpty) {
    controller.text = "1";
  }

  return Padding(
    padding: EdgeInsets.symmetric(vertical: Dimensions.paddingSizeEight),
    child: ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        bool isFieldEmpty = value.text.isEmpty;

        return TextFormField(
          maxLines: isLabel ? 2 : null,
          decoration: InputDecoration(
            errorText: null,
            errorStyle: kanitRegular.copyWith(
                fontSize: Dimensions.fontSizeTextSmall),
            hintText: isLabel ? "Cannot exceed more than 250 words" : null,
            hintStyle: kanitRegular.copyWith(
                fontSize: Dimensions.fontSizeTextMedium),
            labelStyle: kanitRegular.copyWith(
              fontSize: Dimensions.fontSizeTextMedium,
              color: (required && isFieldEmpty)
                  ? AppColor.primaryRed
                  : AppColor.black,
            ),
            labelText: label,
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5,
                color: (required && isFieldEmpty)
                    ? AppColor.primaryRed
                    : AppColor.navyBlue,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5,
                color: (required && isFieldEmpty)
                    ? AppColor.primaryRed
                    : AppColor.green,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(width: 1.5, color: AppColor.primaryRed),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(width: 1.5, color: AppColor.primaryRed),
            ),
          ),
          controller: controller,
          keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
          /* inputFormatters: isDefault ? [
            FilteringTextInputFormatter.digitsOnly
          ] : [],*/
          style: kanitSemibold.copyWith(
            fontSize: Dimensions.fontSizeTextLarge,
          ),
          onChanged: (value) {
            if (isDefault && value.isEmpty) {
              controller.text = "";
              controller.selection = TextSelection.fromPosition(
                  TextPosition(offset: controller.text.length));
            }
          },
          validator: required
              ? (value) {
            if (value == null || value.isEmpty) {
              return 'This field is required';
            }
            return null;
          }
              : null,
        );
      },
    ),
  );
}