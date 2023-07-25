import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/reusable/app_button/app_button.dart';

import '../../../app_theme/colors.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_field/searchField.dart';
import '../../../reusable/generated_scaffold.dart';
import '../../../reusable/global_widget.dart';
import '../controllers/past_orders_controller.dart';

class PastOrdersView extends GetView<PastOrdersController> {
  const PastOrdersView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return appScaffold(
        backgroundColor: AppColors.white,
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          centerTitle: true,
          titleText: "Past Orders",
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  vertical: Get.height * 0.04, horizontal: Get.width * 0.06),
              child: SearchField(
                  controller: controller.searchController,
                  lableText: "Search for services and pet essentials"),
            ),
            Expanded(
              child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: Get.height * 0.015,
                          horizontal: Get.width * 0.04),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.25),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset:
                                  Offset(0, 3), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(Get.height * 0.02),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppText(
                                        "Order Id - XXXX",
                                        style: inter.get16.w600,
                                      ),
                                      AppText(
                                        "29 Nov, 11:59 AM",
                                        style: inter.get12.w400.lightGrey,
                                      )
                                    ],
                                  ),
                                  AppButton(
                                    "Track order",
                                    onPressed: () {},
                                    textStyle: inter.get12.w400.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        vertical: Get.height * 0.008,
                                        horizontal: Get.width * 0.025),
                                  )
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: Get.height * 0.01),
                                child: Divider(
                                  color: AppColors.lookGrey,
                                  thickness: 1,
                                ),
                              ),
                              AppText(
                                "1 x Fresh Kisses dog chews",
                                style: inter.get12.black,
                              ),
                              AppText(
                                "1 x Fresh Kisses dog chews",
                                style: inter.get12.black,
                              ),
                              AppText(
                                "1 x Fresh Kisses dog chews",
                                style: inter.get12.black,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: Get.height * 0.01),
                                child: Divider(
                                  color: AppColors.lookGrey,
                                  thickness: 1,
                                ),
                              ),
                              _statusTile(
                                title: "Cancel Order",
                                price: '₹ 300',
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            )
          ],
        ));
  }

  Widget _statusTile({
    required String title,
    required String price,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.height * 0.005),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            title,
            style: inter.get14.w600.red,
          ),
          AppText(
            price,
            style: inter.get14.w600.black,
          )
        ],
      ),
    );
  }
}
