import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/reusable/app_slider/app_slider.dart';
import '../../../app_theme/assets.dart';
import '../../../app_theme/colors.dart';
import '../../../constants/get_size.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../market_place_home/controllers/market_place_home_controller.dart';
import '../controllers/product_details_controller.dart';

class ProductDetailsView extends GetView<ProductDetailsController> {
  ProductDetailsView({Key? key}) : super(key: key);

  MarketPlaceHomeController _controller = MarketPlaceHomeController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          titleText: "",
        ),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(Get.height * 0.05),
                child: Column(
                  children: [
                    Obx(() => AppSlider(
                        carouselHeight: 250.0,
                        aspectRatio: 2.75 / 1,
                        itemCount: controller.bannerList.length,
                        items: controller.bannerList.map((imageUrl) {
                          return Builder(
                            builder: (BuildContext context) {
                              return AspectRatio(
                                aspectRatio: 2.75 / 1,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.network(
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
                        currentIndex: controller.sliderIndex.value)),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: Get.width * 0.06),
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
                                "Brand name",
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
                                "Fresh Kisses Dog  \nchews",
                                style: TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.w500),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Get.height * 0.005),
                              child: Text(
                                "200 gm",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.brandName),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: Get.height * 0.02),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    color: AppColors.purple,
                                    borderRadius: BorderRadius.circular(5)),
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
                                  "₹100",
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
                      padding:
                          EdgeInsets.symmetric(vertical: Get.height * 0.05),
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
                              "Lorem ipsum dolor sit amet consectetur. Urna vestibulum tellus sollicitudin sit sed tempus. Etiam vitae posuere scelerisque etiam convallis tincidunt nisi odio. Faucibus diam aliquam curabitur enim amet aliquam ut. Aenean id aliquet lacinia pellentesque elit. Id ridiculus fermentum scelerisque neque placerat dignissim leo duis mattis.",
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
          ),
        ));
  }

  InkWell _product(int index) {
    return InkWell(
        onTap: () {
          // Get.toNamed(Routes.PET_FOOD_DETAILS);
        },
        child: Container(
          height: H.h20,
          width: W.w40,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: AppColors.productBorder,
                width: 1,
              ),
              right: BorderSide(
                color: AppColors.productBorder,
                width: 1,
              ),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              top: Get.height * 0.02,
              right: Get.width * 0.04,
              left: Get.width * 0.04,
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Get.width * 0.02,
                  ),
                  child: AspectRatio(
                      aspectRatio: 1 / 1,
                      child: Image.network(
                        "https://images.unsplash.com/photo-1679746556827-a4722297a613?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1170&q=80",
                        fit: BoxFit.cover,
                      )),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: Get.height * 0.02,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: Get.height * 0.01),
                        child: Text(
                          "Brand name",
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.brandName),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: Get.height * 0.005),
                        child: Text(
                          "Fresh Kisses Dog chews",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: Get.height * 0.005),
                        child: Text(
                          "200 gm",
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.brandName),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: Get.height * 0.02),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "₹100",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: AppColors.purple,
                                  borderRadius: BorderRadius.circular(5)),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: Get.width * 0.03,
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
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ));
  }

  PreferredSize _appBar(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(60),
      child: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leadingWidth: 70,
        titleSpacing: 0,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Image.asset(AssetsString.back),
        ),
      ),
    );
  }
}
