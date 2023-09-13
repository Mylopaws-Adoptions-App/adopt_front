import 'package:another_stepper/dto/stepper_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';

class TrackOrderController extends GetxController {
  @override
  void onInit() {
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

  List<StepperData> stepperData = [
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
        title: StepperText("Shipped"),
        iconWidget: Checkbox(
          checkColor: Colors.white,
          activeColor: AppColors.purple,
          value: false,
          onChanged: (value) {},
        )),
    StepperData(
        title: StepperText("Out of  Delivery"),
        iconWidget: Checkbox(
          checkColor: Colors.white,
          activeColor: AppColors.purple,
          value: false,
          onChanged: (value) {},
        )),
    StepperData(
        title: StepperText(
          "Arriving",
        ),
        iconWidget: Checkbox(
          checkColor: Colors.white,
          activeColor: AppColors.purple,
          value: false,
          onChanged: (value) {},
        )),
  ];
}
