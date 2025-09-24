import 'package:flutter/material.dart';

import '../../utils/app_color.dart';
import '../../utils/dimensions.dart';
import '../../utils/styles.dart';


class CustomButton extends StatelessWidget {
  final double? height;
  final double? width;
  final String text;
  final Color? color;
  final Color? textColor;
  final Color? iconColor;
  final double? textSize;
  final Function()? onTap;
  const CustomButton({super.key, this.height = 36, this.width = 105,required this.text,this.color = AppColor.skyBlue,
    this.textColor, this.onTap, this.textSize, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        margin: EdgeInsets.symmetric(horizontal: Dimensions.marginSizeTen,vertical: Dimensions.marginSizeTen),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(Dimensions.radiusEight),
        ),
        child: Center(
          child: Text(text, style: kanitBold.copyWith(color: textColor ?? AppColor.navyBlue,fontSize: textSize )),
        ),
      ),
    );
  }
}