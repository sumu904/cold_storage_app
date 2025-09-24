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
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: AppColor.navyBlue),
        ),
        title: Text(
          'Token Entry',
          style: kanitBold.copyWith(
            fontSize: Dimensions.fontSizeTwenty,
            color: AppColor.navyBlue,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeTwenty,
          vertical: Dimensions.paddingSizeTwentyFive,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeFifteen,
                  vertical: Dimensions.paddingSizeTwenty,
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
                        fontSize: Dimensions.fontSizeTwenty,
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
                                      fontSize: Dimensions.fontSizeTwenty,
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
                                        fontSize: Dimensions.fontSizeSixteen,
                                        color: AppColor.grey3,
                                      ),
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      "No of Sack: ${tokenController.noOfBags.text}",
                                      style: kanitSemibold.copyWith(
                                        fontSize: Dimensions.fontSizeSixteen,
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
                                            fontSize: Dimensions.fontSizeFourteen,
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
                                        fontSize: Dimensions.fontSizeFourteen,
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


/*Widget buildSearchableDropdown(String label, List<String> items,
    RxnString selectedValue,
    {bool required = false,
      String? defaultValue,
      Function(String)? onSelected,
      bool allowAdd = false}) {
  // allowAdd default to false
  return Obx(() {
    if (selectedValue.value == null && defaultValue != null) {
      selectedValue.value = defaultValue;
    }

    TextEditingController controller =
    TextEditingController(text: selectedValue.value ?? "");

    return TextFormField(
      controller: controller,
      readOnly: true,
      style: kanitSemibold.copyWith(
        fontSize: Dimensions.fontSizeFourteen, // Ensure text is not bold
      ),
      // Prevent manual typing
      onTap: () {
        showSearchDialog(
          label,
          items,
          selectedValue,
          controller,
          onSelected,
          allowAdd, // Pass allowAdd dynamically
        );
      },
      decoration: InputDecoration(
        errorText: null,
        errorStyle:
        kanitRegular.copyWith(fontSize: Dimensions.fontSizeTen),
        labelText: label,
        labelStyle: kanitRegular.copyWith(
          fontSize: Dimensions.fontSizeFourteen,
          color: (required &&
              (selectedValue.value == null || selectedValue.value!.isEmpty))
              ? AppColor.primaryRed
              : AppColor.black, // or any color you want for filled state
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1.5,
            color: (required &&
                (selectedValue.value == null || selectedValue.value!.isEmpty))
                ? AppColor.primaryRed
                : AppColor.navyBlue,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1.5,
            color: (required &&
                (selectedValue.value == null || selectedValue.value!.isEmpty))
                ? AppColor.primaryRed
                : AppColor.navyBlue,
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
        contentPadding: EdgeInsets.symmetric(
            horizontal: Dimensions.paddingSizeTwelve,
            vertical: Dimensions.paddingSizeFourteen),
        suffixIcon: Icon(Icons.arrow_drop_down,
            color: AppColor.green), // Dropdown icon
      ),
      validator: required
          ? (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required'; // Error message when the field is empty
        }
        return null; // No error
      }
          : null,
    );
  });
}

void showSearchDialog(String label,
    List<String> items,
    RxnString selectedValue,
    TextEditingController controller,
    Function(String)? onSelected,
    bool allowAdd, // Accept allowAdd parameter
    ) {
  TextEditingController searchController = TextEditingController();
  RxList<String> filteredItems = items.obs;
  RxBool isNewItem = false.obs;

  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Select $label",
                style: kanitRegular.copyWith(
                    fontSize: Dimensions.fontSizeEighteen,
                    color: AppColor.navyBlue)),
            SizedBox(height: 10),

            // 🔍 Search Field
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: AppColor.navyBlue),
                hintText: allowAdd ? "Search or add..." : "Search...",
                hintStyle: kanitSemibold.copyWith(
                    fontSize: Dimensions.fontSizeSixteen,
                    color: AppColor.navyBlue),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 1.5, color: AppColor.green),
                    borderRadius: BorderRadius.circular(12)),
                enabledBorder: OutlineInputBorder(
                    borderSide:
                    BorderSide(width: 1.5, color: AppColor.navyBlue),
                    borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (query) {
                filteredItems.value = items
                    .where((item) =>
                    item.toLowerCase().contains(query.toLowerCase()))
                    .toList();

                // Show "Add" button only if allowed and item is new
                isNewItem.value = allowAdd &&
                    query.isNotEmpty &&
                    !items.contains(query.trim());
              },
            ),
            SizedBox(height: 10),

            // 📋 Search Result List
            Obx(() =>
                Container(
                  height: 200,
                  child: filteredItems.isNotEmpty
                      ? ListView.separated(
                    itemCount: filteredItems.length,
                    separatorBuilder: (_, __) => Divider(),
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(
                          filteredItems[index],
                          style: kanitRegular.copyWith(
                              fontSize: Dimensions.fontSizeFourteen,
                              color: AppColor.navyBlue),
                        ),
                        onTap: () {
                          selectedValue.value = filteredItems[index];
                          if (onSelected != null) {
                            onSelected(filteredItems[index]);
                          }
                          Get.back();
                        },
                      );
                    },
                  )
                      : Center(child: Text("No matches found")),
                )),

            Obx(() =>
            isNewItem.value
                ? ElevatedButton.icon(
              onPressed: () {
                String newItem = searchController.text;
                if (newItem.isNotEmpty) {
                  items.add(newItem);
                  selectedValue.value = newItem;
                  if (onSelected != null) {
                    onSelected(newItem);
                  }
                  Get.back();
                }
              },
              icon: Icon(Icons.add, color: AppColor.white),
              label: Text(
                "Add",
                style: kanitRegular.copyWith(
                    fontSize: Dimensions.fontSizeFourteen,
                    color: AppColor.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.navyBlue,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            )
                : SizedBox()),

            SizedBox(
              height: 10,
            ),

            CustomButton(
                onTap: () => Get.back(),
                text: "OK",
                textColor: AppColor.primaryBlue,
                color: AppColor.navyBlue,
                width: 80),
          ],
        ),
      ),
    ),
  );
}*/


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
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        bool isFieldEmpty = value.text.isEmpty;

        return TextFormField(
          maxLines: isLabel ? 2 : null,
          decoration: InputDecoration(
            errorText: null,
            errorStyle: kanitRegular.copyWith(
                fontSize: Dimensions.fontSizeTen),
            hintText: isLabel ? "Cannot exceed more than 250 words" : null,
            hintStyle: kanitRegular.copyWith(
                fontSize: Dimensions.fontSizeFourteen),
            labelStyle: kanitRegular.copyWith(
              fontSize: Dimensions.fontSizeFourteen,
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
            fontSize: Dimensions.fontSizeFourteen,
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