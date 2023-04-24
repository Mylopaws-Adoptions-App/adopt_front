import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/string.dart';
import 'package:mylos_adoption_app/app/reusable/app_slider/app_slider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../app_theme/colors.dart';
import '../../../app_theme/typography.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/global_widget.dart';
import '../../../reusable/images/default_image.dart';
import '../../sub_category/controllers/sub_category_controller.dart';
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
                              itemCount: controller.productDetails.value
                                      .productImages?.length ??
                                  0,
                              items: controller
                                  .productDetails.value.productImages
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
                              SizedBox(
                                width: Get.width / 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: Get.height * 0.01),
                                      child: Text(
                                        controller.productDetails.value
                                                .brandName ??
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
                                        controller.productDetails.value
                                                .categoryName ??
                                            emptyString,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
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
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(top: Get.height * 0.02),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Obx(() {
                                      if (controller.isUpdate == true) {
                                        var data =
                                            controller.productArgument.value;
                                        return _updateButton(data.quantity ?? 1,
                                            onMin: () {
                                          controller.count =
                                              controller.count - 1;
                                          if (controller.count < 1) {
                                            controller.isUpdate(false);
                                            Get.find<SubCategoryController>()
                                                        .isAdded[
                                                    controller.productArgument
                                                        .value.index!] =
                                                controller.isUpdate(false);
                                          }
                                          data.quantity = data.quantity! - 1;
                                          Get.find<SubCategoryController>()
                                              .updateCartItem(
                                                  data.cartId == 0
                                                      ? controller.cartId.value
                                                          .toString()
                                                      : data.cartId.toString(),
                                                  productId:
                                                      data.productId.toString(),
                                                  quantity: controller.count
                                                      .toString())
                                              .then((value) => Get.find<
                                                          SubCategoryController>()
                                                      .getCartList()
                                                      .then((value) {
                                                    Get.find<SubCategoryController>()
                                                                .productCount[
                                                            controller
                                                                .productArgument
                                                                .value
                                                                .index!] =
                                                        controller.count.value;
                                                  }));
                                        }, onPlus: () {
                                          controller.count =
                                              controller.count + 1;

                                          Get.find<SubCategoryController>()
                                              .updateCartItem(
                                                  data.cartId == 0
                                                      ? controller.cartId.value
                                                          .toString()
                                                      : data.cartId.toString(),
                                                  productId:
                                                      data.productId.toString(),
                                                  quantity: controller.count
                                                      .toString())
                                              .then((value) => Get.find<
                                                          SubCategoryController>()
                                                      .getCartList()
                                                      .then((value) {
                                                    Get.find<SubCategoryController>()
                                                                .productCount[
                                                            controller
                                                                .productArgument
                                                                .value
                                                                .index!] =
                                                        controller.count.value;
                                                  }));
                                        });
                                      } else {
                                        var data =
                                            controller.productArgument.value;
                                        return _addButton(onTap: () {
                                          controller.isUpdate(true);
                                          Get.find<SubCategoryController>()
                                                      .isAdded[
                                                  controller.productArgument
                                                      .value.index!] =
                                              controller.isUpdate(true);
                                          Get.find<SubCategoryController>()
                                              .addToCart(data.productId ?? 1, 1)
                                              .then((value) {
                                            controller.cartId.value = Get.find<
                                                        SubCategoryController>()
                                                    .cartResponse
                                                    .id ??
                                                1;
                                            Get.find<SubCategoryController>()
                                                .getCartList();
                                          });
                                        });
                                      }
                                    }),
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
                                    controller
                                            .productDetails.value.description ??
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
                return _detailsSimmer();
              }
            })));
  }

  Column _detailsSimmer() {
    return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Shimmer.fromColors(
                      baseColor: Color(0xffE6E6E6),
                      highlightColor: AppColors.appGrey.withOpacity(0.5),
                      child: AppSlider(
                          carouselHeight: 250.0,
                          aspectRatio: 2.75 / 1,
                          itemCount: 3,
                          items: [
                            Builder(
                              builder: (BuildContext context) {
                                return AspectRatio(
                                  aspectRatio: 2.75 / 1,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Container(
                                      color: AppColors.appWhite,
                                    ),
                                  ),
                                );
                              },
                            )
                          ],
                          onPageChanged: (index, reason) {
                            controller.sliderIndex.value = index;
                          },
                          currentIndex: controller.sliderIndex.value)),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 80, horizontal: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                textSkeleton(height: 10, width: Get.width*0.20,vertical: 20),
                                textSkeleton(height: 15, width: Get.width / 2),
                                textSkeleton(height: 15, width: Get.width / 2.5),
                                textSkeleton(height: 10, width: Get.width*0.1,vertical: 10),
                              ],
                            ),
                            Column(
                              children: [
                                textSkeleton(height: 35, width: 60,radius: 10),
                                textSkeleton(height: 20, width: 80,vertical: 20),
                              ],
                            ),

                          ],
                        ),
                        textSkeleton(height: 20, width: 120,vertical: 30),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width,),
                        textSkeleton(height: 8, width: Get.width/2,),
                      ],
                    ),
                  ),

                ],
              );
  }

  Widget textSkeleton(
      {required double height,
      required double width,
      double? vertical,
      double? horizontal,double?radius}) {
    return Shimmer.fromColors(
      baseColor: Color(0xffE6E6E6),
      highlightColor: AppColors.appGrey.withOpacity(0.5),
      child: Container(
        height: height,
        width: width,
        margin: EdgeInsets.symmetric(
            vertical: vertical ?? 5, horizontal: horizontal ?? 5),
        decoration: BoxDecoration(
          color: AppColors.appWhite,
          borderRadius: BorderRadius.circular(radius??0)
        ),
      ),
    );
  }

  Widget _updateButton(
    int productCount, {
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
            controller.count.toString(),
            style: inter.get13.w500.white,
          ),
          InkWell(
              onTap: onPlus,
              child: Icon(Icons.add, color: AppColors.white, size: 20))
        ],
      ),
    );
  }

  Widget _addButton({required void Function() onTap}) {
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
