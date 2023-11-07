// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';

import '../../../../../Pages/MainScreen/MainScreen.dart';
import '../../../../core/models/server_response/cart_view.dart';
import '../../../../reusable/generated_scaffold.dart';
import '../../../../routes/app_pages.dart';

class SuccessScreen extends StatefulWidget {
  final bool success;
  CartData? data;

  SuccessScreen({
    Key? key,
    required this.success,
    this.data,
  }) : super(key: key);

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

Color themeColor = const Color(0xFF43D19E);

class _SuccessScreenState extends State<SuccessScreen> {
  double screenWidth = 600;
  double screenHeight = 400;
  FlutterSecureStorage _secu = FlutterSecureStorage();
  Color textColor = const Color(0xFF32567A);

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;

    return appScaffold(
      backgroundColor: AppColors.purple.withOpacity(0.9),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Lottie.network(
              widget.success == true
                  ? "https://assets8.lottiefiles.com/packages/lf20_k6ciq2nn.json"
                  : "https://assets2.lottiefiles.com/packages/lf20_ckcn4hvm.json",
              fit: BoxFit.contain,
            ),
            Center(
              child: Text(
                widget.success == true
                    ? "Thank You!"
                    : "Something went \nwrong",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.success == true ? themeColor : AppColors.red,
                  fontWeight: FontWeight.w600,
                  fontSize: 36,
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.01),
            Text(
              widget.success == true
                  ? "Payment done Successfully"
                  : "Payment wasn't completed",
              style: inter.get16.white,
            ),
            SizedBox(height: screenHeight * 0.05),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.success == true
                    ? "You will be redirected to the home page shortly\nor click here to return to home page"
                    : 'Oops! it seems you dropped the payment page or server issue,Please try again some time',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.06),
            Flexible(
              child: HomeButton(
                title: widget.success == true ? "Go to Order" : 'Go to Home',
                onTap: () async {
                  widget.success == true
                      ? Get.offNamed(Routes.PAST_ORDERS)
                      : Get.to(TestScreen(
                          type: true,
                          pageIndex:
                              await _secu.read(key: 'isExisting') == "true"
                                  ? 0
                                  : 1,
                        ));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeButton extends StatelessWidget {
  HomeButton({Key? key, this.title, this.onTap}) : super(key: key);

  String? title;
  VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(
          color: themeColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            title ?? '',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}
