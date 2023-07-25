import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app_theme/colors.dart';
import '../../../app_theme/typography.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_button/app_button.dart';
import '../../../reusable/generated_scaffold.dart';
import '../../../reusable/global_widget.dart';
import '../controllers/coupons_controller.dart';

class CouponsView extends GetView<CouponsController> {
  const CouponsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return appScaffold(
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          centerTitle: true,
          titleText: "Coupons",
        ),
        body: ListView(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: Get.height * 0.01),
              child: ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.couponList.length,
                itemBuilder: (context, i) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: Get.height * 0.015,
                        horizontal: Get.width * 0.04),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(
                          () => SizedBox(
                            height: 40,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                unselectedWidgetColor: AppColors.black,
                              ),
                              child: Transform.scale(
                                scale: 1.2,
                                child: Radio(
                                  activeColor: AppColors.purple,
                                  value: controller.couponList[i].id,
                                  groupValue: controller.selectedValue.value,
                                  onChanged: (value) {
                                    controller.selectedValue.value =
                                        int.parse(value.toString());
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: Get.width * 0.03),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  children: [
                                    DottedBorder(
                                      borderType: BorderType.RRect,
                                      dashPattern: [5, 5],
                                      color: AppColors.darkGrey,
                                      strokeWidth: 1,
                                      padding: EdgeInsets.all(5),
                                      child: AppText(
                                        controller.couponList[i].coupon,
                                        style: inter.get14.w500.darkGrey,
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                      top: Get.height * 0.01,
                                      bottom: Get.height * 0.005),
                                  child: AppText(
                                    controller.couponList[i].intro,
                                    style: inter.get14.w400.darkGrey,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: Get.height * 0.005),
                                  child: AppText(
                                    controller.couponList[i].value,
                                    style: inter.get14.w500.purple,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: Get.height * 0.005),
                                  child: AppText(
                                    controller.couponList[i].validity,
                                    style: inter.get12.w400.windGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Divider(
                    color: AppColors.lookGrey,
                    thickness: 1,
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  top: Get.height * 0.02, bottom: Get.height * 0.02),
              child: Align(
                alignment: Alignment.center,
                child: AppButton(
                  "APPLY COUPONS",
                  onPressed: () {},
                  padding: EdgeInsets.symmetric(
                      vertical: Get.height * 0.02,
                      horizontal: Get.width * 0.15),
                ),
              ),
            )
          ],
        ));
  }
}
