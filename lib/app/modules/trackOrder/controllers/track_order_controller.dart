import 'package:another_stepper/dto/stepper_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/order_details.dart';

class TrackOrderController extends GetxController {
  ShippingAddress? shippingAddress;

  @override
  void onInit() {
    stepperData = Get.arguments[2] == false
        ? [
            StepperData(
                title: StepperText(
                  "Ordered",
                ),
                iconWidget: Checkbox(
                  checkColor: Colors.white,
                  activeColor: AppColors.purple,
                  value: true,
                  onChanged: (value) {},
                )),
            StepperData(
                title: StepperText("Processing"),
                iconWidget: Checkbox(
                  checkColor: Colors.white,
                  activeColor: AppColors.purple,
                  value: (Get.arguments[1].toLowerCase() ==
                          "delivered".toLowerCase() ||
                      Get.arguments[1].toLowerCase() ==
                          "dispatched".toLowerCase() ||
                      Get.arguments[1].toLowerCase() ==
                          "processing".toLowerCase()),
                  onChanged: (value) {},
                )),
            StepperData(
                title: StepperText("Dispatched"),
                iconWidget: Checkbox(
                  checkColor: Colors.white,
                  activeColor: AppColors.purple,
                  value: (Get.arguments[1].toLowerCase() ==
                          "delivered".toLowerCase() ||
                      Get.arguments[1].toLowerCase() ==
                          "dispatched".toLowerCase()),
                  onChanged: (value) {},
                )),
            StepperData(
                title: StepperText(
                  "Delivered",
                ),
                iconWidget: Checkbox(
                  checkColor: Colors.white,
                  activeColor: AppColors.purple,
                  value: Get.arguments[1].toLowerCase() ==
                      "delivered".toLowerCase(),
                  onChanged: (value) {},
                )),
          ]
        : [
            StepperData(
                title: StepperText(
                  "Cancelled",
                ),
                iconWidget: Checkbox(
                  checkColor: Colors.white,
                  activeColor: AppColors.purple,
                  value: true,
                  onChanged: (value) {},
                )),
            StepperData(
                title: StepperText("Return in Progress"),
                iconWidget: Checkbox(
                  checkColor: Colors.white,
                  activeColor: AppColors.purple,
                  value: (Get.arguments[1].toLowerCase() ==
                          "return_in_progress".toLowerCase() ||
                      Get.arguments[1].toLowerCase() ==
                          "return_completed".toLowerCase() ||
                      Get.arguments[1].toLowerCase() ==
                          "refunded".toLowerCase()),
                  onChanged: (value) {},
                )),
            StepperData(
                title: StepperText("Return Completed"),
                iconWidget: Checkbox(
                  checkColor: Colors.white,
                  activeColor: AppColors.purple,
                  value: (Get.arguments[1].toLowerCase() ==
                          "return_completed".toLowerCase() ||
                      Get.arguments[1].toLowerCase() ==
                          "refunded".toLowerCase()),
                  onChanged: (value) {},
                )),
            StepperData(
                title: StepperText(
                  "Refunded",
                ),
                iconWidget: Checkbox(
                  checkColor: Colors.white,
                  activeColor: AppColors.purple,
                  value: Get.arguments[1].toLowerCase() ==
                      "refunded".toLowerCase(),
                  onChanged: (value) {},
                )),
          ];
    fetchOrdersDetails(Get.arguments[0]).then((value) {});

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  bool isChecked = false;

  Color getColor(Set<MaterialState> states) {
    const Set<MaterialState> interactiveStates = <MaterialState>{
      MaterialState.pressed,
      MaterialState.hovered,
      MaterialState.focused,
    };
    if (states.any(interactiveStates.contains)) {
      return Color(0xff691A47);
    }
    return Color(0xff691A47);
  }

  List<StepperData> stepperData = [];

  Future fetchOrdersDetails(String id) async {
    return await UserRepo.getInstance().getOrderDetails(id).then((value) {
      value.fold((l) {}, (r) {
        shippingAddress = r.shippingAddress;
        update();
      });
    });
  }
}
