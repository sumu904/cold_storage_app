import 'package:crop_track/features/screens/home/counted_token/screen/counted_token_screen.dart';
import 'package:crop_track/features/screens/home/empty_token/controller/empty_token_controller.dart';
import 'package:crop_track/features/screens/home/empty_token/screen/empty_token_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/list/dolil_list.dart';
import '../../../common/widgets/custom_button.dart';
import '../../../common/widgets/drawer_menu.dart';
import '../../../routes/routes_name.dart';
import '../../../utils/app_color.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/styles.dart';

class HomeScreen extends StatelessWidget {
  GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final List<String> dolilTypes = ["Empty Token", "Counted Token"];
  final EmptyTokenController controller = Get.put(EmptyTokenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: DrawerMenu(),

      backgroundColor: AppColor.primaryBlue,
      body: SafeArea(
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    "assets/images/home_bg.jpg",
                    fit: BoxFit.fitWidth,
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    right: 10,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            _scaffoldKey.currentState!.openDrawer();
                          },
                          icon: Icon(Icons.menu, color: AppColor.navyBlue),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Welcome to Rahabar Cold Storage',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: kanitSemibold.copyWith(
                              color: AppColor.navyBlue,
                              fontSize: Dimensions.fontSizeTwenty,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            /*CustomButton(
              onTap: () {
                Get.toNamed(RoutesName.tokenEntryScreen);
              },
              text: 'Token Entry',
              width: double.infinity,
              height: 50,
              textSize: Dimensions.fontSizeEighteen,
            ),*/
            // After the CustomButton and SizedBox
            const SizedBox(height: 20),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GridView.builder(
                  itemCount: dolilData.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    final dolil = dolilData[index];
                    return Card(
                      color: dolil["color"],
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 4,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () async {
                          if (dolil["title"] == "Empty Token") {
                            //await controller.fetchTokens();
                            Get.to(() => EmptyTokenScreen());
                          }
                          if (dolil["title"] == "Counted Token") {
                            Get.to(() => CountedTokenScreen());
                          }
                        },
                        child: Center(
                          child: Text(
                            dolil["title"],
                            style: kanitBold.copyWith(fontSize: Dimensions.fontSizeEighteen,color: AppColor.navyBlue),
                            textAlign: TextAlign.center,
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
      ),
    );
  }
}
