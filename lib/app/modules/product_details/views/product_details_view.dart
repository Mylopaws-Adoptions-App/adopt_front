import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/string.dart';
import 'package:mylos_adoption_app/app/reusable/app_slider/app_slider.dart';
import '../../../app_theme/assets.dart';
import '../../../app_theme/colors.dart';
import '../../../constants/get_size.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/images/default_image.dart';
import '../../market_place_home/controllers/market_place_home_controller.dart';
import '../controllers/product_details_controller.dart';

class ProductDetailsView extends GetView<ProductDetailsController> {
  ProductDetailsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          titleText: "",
        ),
        body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Obx(() {
              if (controller.isLoading.isFalse) {
                return Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(Get.height * 0.05),
                      child: Column(
                        children: [
                          AppSlider(
                              carouselHeight: 250.0,
                              aspectRatio: 2.75 / 1,
                              itemCount: controller
                                      .productDetails.productImages?.length ??
                                  0,
                              items: controller.productDetails.productImages
                                  ?.map((imageUrl) {
                                return Builder(
                                  builder: (BuildContext context) {
                                    return AspectRatio(
                                      aspectRatio: 2.75 / 1,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: DefaultImage(
                                          imageUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }).toList(),
                              onPageChanged: (index, reason) {
                                controller.sliderIndex.value = index;
                              },
                              currentIndex: controller.sliderIndex.value),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: Get.width * 0.06),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: Get.height * 0.01),
                                    child: Text(
                                      controller.productDetails.brandName ??
                                          emptyString,
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.brandName),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: Get.height * 0.005),
                                    child: Text(
                                      controller.productDetails.categoryName ??
                                          emptyString,
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: Get.height * 0.005),
                                    child: Text(
                                      " ${controller.productDetails.weight} ${controller.productDetails.weightUnitName}",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.brandName),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(top: Get.height * 0.02),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          color: AppColors.purple,
                                          borderRadius:
                                              BorderRadius.circular(5)),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: Get.width * 0.06,
                                            vertical: Get.height * 0.01),
                                        child: Center(
                                            child: Text(
                                          "Add",
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                              color: AppColors.appWhite),
                                        )),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: Get.height * 0.02),
                                      child: Text(
                                        "₹${controller.productDetails.price}",
                                        style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.05),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Description",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: Get.height * 0.02),
                                  child: Text(
                                    controller.productDetails.description ??
                                        emptyString,
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.brandName),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              } else {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
            })));
  }
}
