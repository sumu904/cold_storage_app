import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../features/auth/controller/user_controller.dart';
import '../../utils/app_color.dart';
import '../../utils/dimensions.dart';
import '../../utils/styles.dart';

class DrawerMenu extends StatefulWidget {
  @override
  State<DrawerMenu> createState() => _DrawerMenuState();
}

class _DrawerMenuState extends State<DrawerMenu> {
  final userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColor.primaryBlue,
      child: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              ListTile(
                onTap: () {

                },
                leading: Icon(
                  Icons.headphones,
                  size: Dimensions.drawerIconSize,
                  color: AppColor.navyBlue,
                ),
                title: Text(
                  "Help Line",
                  style: kanitSemibold.copyWith(
                    fontSize: Dimensions.fontSizeTextLarge,
                    color: AppColor.navyBlue,
                  ),
                ),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(
                  Icons.settings_outlined,
                  size: Dimensions.drawerIconSize,
                  color: AppColor.navyBlue,
                ),
                title: Text(
                  "Settings",
                  style: kanitSemibold.copyWith(
                    fontSize: Dimensions.fontSizeTextLarge,
                    color: AppColor.navyBlue,
                  ),
                ),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(
                  Icons.lock_open_outlined,
                  size: Dimensions.drawerIconSize,
                  color: AppColor.navyBlue,
                ),
                title: Text(
                  "Change Password",
                  style: kanitSemibold.copyWith(
                    fontSize: Dimensions.fontSizeTextLarge,
                    color: AppColor.navyBlue,
                  ),
                ),
              ),
              ListTile(
                onTap: () {
                  userController.logout();
                },
                leading: Icon(
                  Icons.logout,
                  size: Dimensions.drawerIconSize,
                  color: AppColor.navyBlue,
                ),
                title: Text(
                  "Log out",
                  style: kanitSemibold.copyWith(
                    fontSize: Dimensions.fontSizeTextLarge,
                    color: AppColor.navyBlue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
