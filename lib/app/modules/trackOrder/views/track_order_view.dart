import 'package:another_stepper/widgets/another_stepper.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';

import '../../../app_theme/typography.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/generated_scaffold.dart';
import '../controllers/track_order_controller.dart';

class TrackOrderView extends GetView<TrackOrderController> {
  TrackOrderView({Key? key}) : super(key: key);

  TrackOrderController controller = Get.find<TrackOrderController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder(builder: (TrackOrderController controller) {
      return appScaffold(
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          content: Text("Track Order"),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 2,
                width: Get.width,
                color: AppColors.deepWhite,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: AnotherStepper(
                  stepperList: controller.stepperData,
                  stepperDirection: Axis.vertical,
                  iconWidth: 20,
                  iconHeight: 20,
                  verticalGap: 30,
                  activeBarColor: AppColors.purple,
                  inActiveBarColor: AppColors.appGrey,
                  activeIndex: Get.arguments[2] == true ? Get.arguments[1]
                      .toLowerCase() ==
                      "refunded".toLowerCase()
                      ? 3
                      : Get.arguments[1]
                      .toLowerCase() ==
                      "return_completed".toLowerCase()
                      ? 2
                      : Get.arguments[1]
                      .toLowerCase() ==
                      "cancelled".toLowerCase() ? 0 : 1 : Get.arguments[1]
                      .toLowerCase() ==
                      "delivered".toLowerCase()
                      ? 3
                      : Get.arguments[1]
                      .toLowerCase() ==
                      "dispatched".toLowerCase()
                      ? 2
                      : Get.arguments[1]
                      .toLowerCase() ==
                      "confirmed".toLowerCase() ? 0 : 1,
                  barThickness: 3,
                ),
              ),
              Container(
                height: 10,
                width: Get.width,
                color: AppColors.deepWhite,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Delivery by Mylopaws",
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
                            Get.arguments[0],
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                            controller.shippingAddress?.address1 ?? '',
                            style: inter.get12.w400.black,
                          ),
                          Text(
                            "${controller.shippingAddress?.houseNo},${controller.shippingAddress?.address1},${controller.shippingAddress?.city},${controller.shippingAddress?.country},${controller.shippingAddress?.houseNo}",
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
        ),
      );
    });
  }
}
