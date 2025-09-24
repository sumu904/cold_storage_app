import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../../utils/app_color.dart';

class CustomIndicator extends StatelessWidget {
  final Color? color;
  final Color? alternateColor;
  final double size;

  const CustomIndicator({
    Key? key,
    this.color,
    this.alternateColor,
    this.size = 50.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = color ?? AppColor.skyBlue;
    final Color secondaryColor = alternateColor ?? AppColor.green;

    return SpinKitPulse(
      size: size,
      itemBuilder: (BuildContext context, int index) {
        return DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: index.isEven ? primaryColor : secondaryColor,
          ),
        );
      },
    );
  }
}


/*final spinkit = SpinKitPulse(
  itemBuilder: (BuildContext context, int index) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: index.isEven ? AppColor.skyBlue : AppColor.green,
      ),
    );
  },
);*/
