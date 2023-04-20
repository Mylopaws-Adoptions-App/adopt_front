import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/string.dart';
import 'package:mylos_adoption_app/app/reusable/app_slider/app_slider.dart';
import '../../../app_theme/colors.dart';
import '../../../app_theme/typography.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/global_widget.dart';
import '../../../reusable/images/default_image.dart';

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
                                      .productDetails.value.productImages?.length ??
                                  0,
                              items: controller.productDetails.value.productImages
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
                                      controller.productDetails.value.brandName ??
                                          emptyString,
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.lightGrey),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: Get.height * 0.005),
                                    child: Text(
                                      controller.productDetails.value.categoryName ??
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
                                      " ${controller.productDetails.value.weight} ${controller.productDetails.value.weightUnitName}",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.lightGrey),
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
                                    // Obx(() {
                                    //   if (isAdded == true) {
                                    //     return _updateButton(productCount, i, onMin: () {
                                    //       if (productCount <= 1) {
                                    //         isAdded = false;
                                    //       }
                                    //       productCount[i] = productCount[i] - 1;
                                    //       controller.updateCartItem(cartId[i].toString(),
                                    //           productId: results?[i].id.toString(),
                                    //           quantity: productCount[i].toString()).then((value) =>  controller.getCartList());
                                    //     }, onPlus: () {
                                    //       productCount[i] = productCount[i] + 1;
                                    //       controller.updateCartItem(cartId[i].toString(),
                                    //           productId: results?[i].id.toString(),
                                    //           quantity: productCount[i].toString()).then((value) => controller.getCartList());
                                    //     });
                                    //   } else {
                                    //     return _addButton(results, i, isAdded, onTap: () {
                                    //       controller
                                    //           .addToCart(results?[i].id ?? 0, 1)
                                    //           .then((value) {
                                    //         cartId[i]= controller.cartResponse.id??0;
                                    //         isAdded[i] = true;
                                    //         controller.getCartList();
                                    //       });}}}),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: Get.height * 0.02),
                                      child: Text(
                                        "₹${controller.productDetails.value.price}",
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
                                    controller.productDetails.value.description ??
                                        emptyString,
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.lightGrey),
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

  Widget _updateButton(
     int productCount,
      {
        required void Function() onMin,
        required void Function() onPlus,
      }) {
    return Container(
      height: 30,
      width: 82,
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.02),
      decoration: BoxDecoration(
          color: AppColors.purple, borderRadius: BorderRadius.circular(5)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
              onTap: onMin,
              child: Icon(Icons.remove, color: AppColors.white, size: 20)),
          AppText(
            productCount.toString(),
            style: inter.get13.w500.white,
          ),
          InkWell(
              onTap: onPlus,
              child: Icon(Icons.add, color: AppColors.white, size: 20))
        ],
      ),
    );
  }

  Widget _addButton(
   int i, RxList<dynamic> isAdded,
      {required void Function() onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.purple, borderRadius: BorderRadius.circular(5)),
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: Get.width * 0.03, vertical: Get.height * 0.01),
          child: Center(
              child: Text(
                "Add",
                style: inter.get14.w500.white,
              )),
        ),
      ),
    );
  }
}
