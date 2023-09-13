import 'package:another_stepper/widgets/another_stepper.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';

import '../../../app_theme/assets.dart';
import '../../../app_theme/typography.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/generated_scaffold.dart';
import '../controllers/track_order_controller.dart';

class TrackOrderView extends GetView<TrackOrderController> {
  const TrackOrderView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return appScaffold(
      appBar: LopawsAppBar(
        appBarType: BarType.normal,
        content: Text("Track Order"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Arriving on Friday",
                      style: inter.get18.w500.purple,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "See all orders",
                        style: inter.get12.w500.textColor(Colors.blue),
                      ),
                    ),
                  ],
                ),
                Image.network(
                  'https://images.unsplash.com/photo-1618921438889-d4bab3daa021?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG'
                  '90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1915&q=80',
                  height: 100,
                  width: 50,
                ),
              ],
            ),
          ),
          Container(
            height: 2,
            width: Get.width,
            color: AppColors.deepWhite,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: AnotherStepper(
              stepperList: controller.stepperData,
              stepperDirection: Axis.vertical,
              iconWidth: 20,
              iconHeight: 20,
              verticalGap: 30,
              activeBarColor: AppColors.purple,
              inActiveBarColor: AppColors.appGrey,
              activeIndex: 1,
              barThickness: 3,
            ),
          ),
          Container(
            height: 10,
            width: Get.width,
            color: AppColors.deepWhite,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Delivery by MyLopaws",
                      style: inter.get18.w500.purple,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Tracking id: ",
                        style: inter.get12.w700.black,
                      ),
                      Text(
                        "64545343",
                        style: inter.get12.w300,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 10,
            width: Get.width,
            color: AppColors.deepWhite,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Shipping Address",
                      style: inter.get18.w500.purple,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Shiwan,",
                        style: inter.get12.w400.black,
                      ),
                      Text(
                        "B-16/76, ghalona colony, Mumbai, india (145678)",
                        style: inter.get12.w300,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 10,
            width: Get.width,
            color: AppColors.deepWhite,
          ),
        ],
      ),
    );
  }
}
