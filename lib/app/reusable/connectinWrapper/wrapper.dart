import 'package:connectivity_wrapper/connectivity_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';

import '../generated_scaffold.dart';

class connectionWrapper extends StatefulWidget {
  final widget;
  const connectionWrapper({
    super.key,
    this.widget,
  });

  @override
  State<connectionWrapper> createState() => _connectionWrapperState();
}

class _connectionWrapperState extends State<connectionWrapper> {
  @override
  Widget build(BuildContext context) {
    return ConnectivityWidgetWrapper(
      child: widget.widget ?? SizedBox(),
      disableInteraction: true,
      offlineWidget: SafeArea(
        child: appScaffold(
            backgroundColor: AppColors.black.withOpacity(0.2),
            body: Stack(
              alignment: AlignmentDirectional.bottomCenter,
              children: [
                ClipPath(
                  clipper: CurveClipper(),
                  child: Container(
                    height: 300,
                    width: Get.width,
                    decoration: BoxDecoration(
                      color: AppColors.purple,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Lottie.asset('assets/images/no_internet.json', width: 180),
                      Padding(
                        padding: EdgeInsets.only(bottom: Get.height * 0.02),
                        child: Text(
                          "No Internet",
                          style: inter.get40.white.w600.space09,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            left: Get.height * 0.02, right: Get.height * 0.02, bottom: Get.height * 0.05),
                        child: Text(
                          "You are not connected to the internet Make sure Wi-Fi is on, Flight mode is off and try again.",
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          style: inter.get10.white.w400.space09,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            )),
      ),
    );
  }
}

class CurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 60); // Start at the top-left corner
    path.quadraticBezierTo(size.width / 2, 0, size.width, 60); // Define a quadratic curve
    path.lineTo(size.width, size.height); // Draw a straight line to the bottom-right corner
    path.lineTo(0, size.height); // Draw a straight line to the bottom-left corner
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
