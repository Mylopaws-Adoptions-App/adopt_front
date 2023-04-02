import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';

import '../../../app_theme/typography.dart';
import '../../../reusable/app_button/app_button.dart';
import '../../../reusable/global_widget.dart';
import '../controllers/no_address_controller.dart';

class NoAddressView extends GetView<NoAddressController> {
  const NoAddressView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 260,
        width: 300,
        padding: EdgeInsets.all(Get.height * 0.03),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20), color: AppColors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              'No Address found !',
              style: inter.get16.w500,
            ),
            AppButton(
              "Add",
              onPressed: () {},
              textStyle: inter.get16.w500.white,
              padding: EdgeInsets.symmetric(
                  vertical: Get.height * 0.022, horizontal: Get.width * 0.22),
            ),
            AppTextButton(
              "Cancel",
              onPressed: () {},
              textStyle: inter.get16.w500.purple,

            )
          ],
        ),
      ),
    );
  }
}
