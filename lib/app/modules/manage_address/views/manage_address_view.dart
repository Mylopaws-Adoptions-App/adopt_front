import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/assets.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/reusable/app_button/app_button.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';

import '../../../app_theme/colors.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/generated_scaffold.dart';
import '../../../reusable/global_widget.dart';
import '../controllers/manage_address_controller.dart';

class ManageAddressView extends GetView<ManageAddressController> {
  const ManageAddressView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return appScaffold(
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          centerTitle: true,
          titleText: "Manage Address",
        ),
        body: ListView(
          children: [
            ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 2,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: Get.height * 0.015,
                        horizontal: Get.width * 0.04),
                    child: Container(
                      padding: EdgeInsets.only(
                          top: Get.height * 0.02,
                          right: Get.height * 0.02,
                          left: Get.height * 0.02,
                          bottom: Get.height * 0.01),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.25),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: Offset(0, 3), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: DefaultImage(
                              AssetsString.home,
                              height: 20,
                              width: 20,
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: Get.width * 0.03),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    "Home",
                                    style: inter.get16.w500.black,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: Get.height * 0.005),
                                    child: AppText(
                                      "Lorem ipsum dolor sit amet consectetur. Etiam lectus purus cras varius morbi donec quis. Purus cras varius morbi donec quis",
                                      style: inter.get12.w400.black,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: Get.height * 0.005),
                                    child: AppText(
                                      "Phone number : 9xxxxxxxxx",
                                      style: inter.get12.w400.black,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AppTextButton(
                                        "EDIT",
                                        onPressed: () {},
                                      ),
                                      AppTextButton(
                                        "DELETE",
                                        onPressed: () {},
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }),
            Padding(
              padding: EdgeInsets.only(
                  top: Get.height * 0.02, bottom: Get.height * 0.02),
              child: Align(
                alignment: Alignment.center,
                child: AppButton(
                  "ADD NEW ADDRESS",
                  onPressed: () {},
                  padding: EdgeInsets.symmetric(
                      vertical: Get.height * 0.02,
                      horizontal: Get.width * 0.22),
                ),
              ),
            )
          ],
        ));
  }
}
