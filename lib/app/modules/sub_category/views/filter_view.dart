import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../app_theme/assets.dart';
import '../../../app_theme/colors.dart';
import '../../../core/api_service/repo/user_repo.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_button/app_button.dart';
import '../../../reusable/app_icon/custom_icon.dart';
import '../../../reusable/global_widget.dart';
import '../controllers/sub_category_controller.dart';

class ListedItem {
  final String title;
  final String quantity;

  var isSelected = false.obs;

  ListedItem(
      {required this.title, bool isSelected = false, required this.quantity}) {
    this.isSelected.value = isSelected;
  }
}

class FilterView extends GetView<SubCategoryController> {
  const FilterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double? min;
    double? max;
    return Container(
      decoration: BoxDecoration(
          color: AppColors.white, borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: EdgeInsets.symmetric(
            vertical: Get.height * 0.02, horizontal: Get.width * 0.02),
        child: Wrap(
          children: [
            IntrinsicHeight(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _title(),
                  _categoryBox(),
                  _rangeSlider(min, max),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _title() {
    return LopawsAppBar(
        backGroundColor: AppColors.white,
        centerTitle: true,
        appBarType: BarType.normal,
        leadingWidget: SizedBox.shrink(),
        titleText: "Filters",
        actionWidget: [
          ImageButton(
              height: 22,
              width: 22,
              path: AssetsString.close,
              onPressed: () {
                controller.getData();
                Get.back();
              }),
        ]);
  }

  Widget _categoryBox() {
    return GetBuilder(builder: (SubCategoryController subCategoryController) {
      return Padding(
        padding: EdgeInsets.only(
            top: Get.height * 0.1,
            left: Get.width * 0.01,
            right: Get.width * 0.01),
        child: Container(
          height: Get.height * 0.35,
          width: Get.width,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.only(top: Get.height * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.06),
                  child: AppText("Categories", style: inter.get20.w500.black),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Get.height * 0.02,
                    ),
                    child: ScrollbarTheme(
                      data: ScrollbarThemeData(
                        trackColor:
                            MaterialStateProperty.all(AppColors.smokeGray),
                        thumbColor: MaterialStateProperty.all(AppColors.black),
                        trackVisibility: MaterialStateProperty.all(true),
                        radius: Radius.circular(5),
                      ),
                      child: controller.selectedItem.isNotEmpty
                          ? Scrollbar(
                              thumbVisibility: true,
                              trackVisibility: true,
                              controller: controller.scrollController,
                              child: ListView.builder(
                                  controller: controller.scrollController,
                                  itemCount: controller.selectedItem.length,
                                  itemBuilder: (context, int i) {
                                    return Obx(() => GestureDetector(
                                          onTap: () async {
                                            if (controller.selectedItem[i]
                                                    .isSelected ==
                                                true) {
                                              controller.productResult.clear();
                                              controller.selectedItem[i]
                                                  .isSelected = false;
                                              controller.catSelected.value =
                                                  false;
                                              controller.update();
                                              for (int i = 0;
                                                  i <
                                                      controller
                                                          .selectedItem.length;
                                                  i++) {
                                                if (controller.selectedItem[i]
                                                        .isSelected ==
                                                    true) {
                                                  controller.catSelected.value =
                                                      true;
                                                  controller.update();
                                                  await UserRepo.getInstance()
                                                      .getProductList(
                                                          id: controller
                                                              .selectedItem[i]
                                                              .id)
                                                      .then((response) {
                                                    controller.productList =
                                                        response!;
                                                    controller.productResult
                                                        .addAll(controller
                                                                .productList
                                                                .results
                                                                ?.where((element) =>
                                                                    element
                                                                        .categoryName !=
                                                                    null)
                                                                .toList() ??
                                                            []);
                                                  });
                                                }
                                              }
                                            } else {
                                              controller.selectedItem[i]
                                                  .isSelected = true;
                                              controller.catSelected.value =
                                                  true;
                                              controller.update();
                                              controller.productResult.clear();
                                              for (int i = 0;
                                                  i <
                                                      controller
                                                          .selectedItem.length;
                                                  i++) {
                                                if (controller.selectedItem[i]
                                                        .isSelected ==
                                                    true) {
                                                  await UserRepo.getInstance()
                                                      .getProductList(
                                                          id: controller
                                                              .selectedItem[i]
                                                              .id)
                                                      .then((response) {
                                                    controller.productList =
                                                        response!;
                                                    controller.productResult
                                                        .addAll(controller
                                                                .productList
                                                                .results
                                                                ?.where((element) =>
                                                                    element
                                                                        .categoryName !=
                                                                    null)
                                                                .toList() ??
                                                            []);
                                                  });
                                                }
                                              }
                                            }
                                            if (controller.catSelected.value ==
                                                false) {
                                              controller.productResult.clear();
                                              controller.getData();
                                            }
                                            controller.update();
                                          },
                                          child: Container(
                                            color: controller.selectedItem[i]
                                                        .isSelected ==
                                                    true
                                                ? AppColors.skyBlue
                                                    .withOpacity(0.2)
                                                : AppColors.white,
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: Get.height * 0.006,
                                                  horizontal: Get.width * 0.06),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  AppText(
                                                      controller.selectedItem[i]
                                                              .name ??
                                                          "",
                                                      style: inter
                                                          .get16.w400.black),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ));
                                  }),
                            )
                          : Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: Get.width * 0.15),
                              child: Center(
                                  child: Text(
                                "There are no filter category for now please try again latter",
                                textAlign: TextAlign.center,
                                style: inter
                                  ..w800.get10.textColor(AppColors.appGrey),
                              )),
                            ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _rangeSlider(double? min, double? max) {
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: Get.width * 0.08, vertical: Get.height * 0.04),
            child: AppText(
              "Price Range",
              style: inter.get16.w400.black,
            ),
          ),
          Container(
              height: 40,
              padding: EdgeInsets.symmetric(
                horizontal: Get.width * 0.1,
              ),
              child: Obx(
                () => SfRangeSliderTheme(
                  data: SfRangeSliderThemeData(
                      thumbRadius: 12,
                      activeTrackHeight: 6,
                      inactiveTrackHeight: 6,
                      labelOffset: Offset(0, 25),
                      activeLabelStyle: inter.get14.w400.black,
                      inactiveLabelStyle: inter.get14.w400.black,
                      tooltipBackgroundColor: AppColors.black,
                      overlappingThumbStrokeColor: AppColors.black),
                  child: SfRangeSlider(
                    activeColor: AppColors.black,
                    inactiveColor: AppColors.skyGrey,
                    startThumbIcon: Container(
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.black, width: 4)),
                    ),
                    endThumbIcon: Container(
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.black, width: 4)),
                    ),
                    labelFormatterCallback:
                        (dynamic actualValue, String formattedText) {
                      return actualValue == 10
                          ? 'Rs. $formattedText+'
                          : 'Rs. $formattedText';
                    },
                    tooltipShape: SfPaddleTooltipShape(),
                    min: controller.min,
                    max: controller.max,
                    onChanged: (values) {
                      controller.currentRange.value = values;
                      setState(() {
                        min = values.start;
                        max = values.end;
                      });
                    },
                    showLabels: true,
                    enableTooltip: true,
                    values: controller.currentRange.value,
                  ),
                ),
              )),
          Padding(
            padding: EdgeInsets.only(
                top: Get.height * 0.08, bottom: Get.height * 0.02),
            child: Align(
              alignment: Alignment.center,
              child: AppButton(
                "Confirm",
                onPressed: () {
                  print(min);
                  print(max);
                  if (min != null && max != null) {
                    controller.priceRange(min, max);
                  }

                  Get.back();
                },
                padding: EdgeInsets.symmetric(
                    vertical: Get.height * 0.015, horizontal: Get.width * 0.15),
              ),
            ),
          )
        ],
      );
    });
  }
}
