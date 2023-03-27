import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../routes/app_pages.dart';
import '../../../../components/app_color.dart';
import '../../../../components/app_icons_path.dart';
import '../../../../components/get_size.dart';
import '../controllers/market_place_home_controller.dart';

class PetFoodDetails extends GetView<MarketPlaceHomeController> {
  const PetFoodDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double itemHeight = (Get.height - kToolbarHeight - 24) / 2.2;
    final double itemWidth = Get.width / 2;
    return Scaffold(
        appBar: _appBar(context),
        body: Stack(
          children: [
            SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(
                    height: Get.height * 0.15,
                    child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: controller.filterTitle.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, i) {
                          return _filterOption(i);
                        }),
                  ),
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 150.0,
                      enlargeCenterPage: true,
                      autoPlay: true,
                      aspectRatio: 2.75 / 1,
                      autoPlayCurve: Curves.fastOutSlowIn,
                      enableInfiniteScroll: true,
                      autoPlayAnimationDuration: Duration(milliseconds: 800),
                      viewportFraction: 0.8,
                      onPageChanged: (index, reason) {
                        controller.sliderIndex.value = index;
                      },
                    ),
                    items: controller.bannerList.map((imageUrl) {
                      return Builder(
                        builder: (BuildContext context) {
                          return AspectRatio(
                            aspectRatio: 2.75 / 1,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                  Obx(() => Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: Get.height * 0.02),
                        child: CustomIndicator(
                          itemCount: controller.bannerList.length,
                          currentIndex: controller.sliderIndex.value,
                        ),
                      )),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: (itemWidth / itemHeight),
                    ),
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return _product(index);
                    },
                  )
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: Get.height * 0.08,
                width: Get.width,
                decoration: BoxDecoration(
                    color: AppColors.purple,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(30))),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: Get.height * 0.02,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: Get.width * 0.06),
                            child: Image.asset(AppIcons.cart),
                          ),
                          RichText(
                            text: TextSpan(
                              text: 'Cart total ',
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.appWhite),
                              children: <TextSpan>[
                                TextSpan(
                                    text: '(1 item)',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.appWhite,
                                        fontSize: 12)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: Get.width * 0.08),
                        child: Text(
                          "₹100",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: AppColors.appWhite),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ));
  }

  InkWell _product(int index) {
    return InkWell(
        onTap: () {
          Get.toNamed(Routes.PRODUCT_DETAILS);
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

  Widget _filterOption(int i) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: Get.height * 0.01,
        horizontal: Get.height * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: AppColors.smokeGray),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: Get.height * 0.01),
            child: Text(
              controller.filterTitle[i],
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          )
        ],
      ),
    );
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
          child: Image.asset(AppIcons.back),
        ),
        title: Text(
          "Pet Food",
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500),
        ),
        actions: [Image.asset(AppIcons.filter), Image.asset(AppIcons.search)],
      ),
    );
  }
}

class CustomIndicator extends StatelessWidget {
  final int itemCount;
  final int currentIndex;
  final double dotSize;
  final double dotSpacing;
  final Color dotColor;
  final Color activeDotColor;

  CustomIndicator({
    required this.itemCount,
    required this.currentIndex,
    this.dotSize = 14.0,
    this.dotSpacing = 14.0,
    this.dotColor = AppColors.smokeGray,
    this.activeDotColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(itemCount, (index) {
        return currentIndex == index
            ? Container(
                width: 28,
                height: dotSize + 2,
                decoration: BoxDecoration(
                    color: AppColors.purple,
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                  child: Text(
                    "${currentIndex + 1}/${itemCount}",
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 8,
                        color: Colors.white),
                  ),
                ),
              )
            : Container(
                width: dotSize,
                height: dotSize,
                margin: EdgeInsets.symmetric(horizontal: dotSpacing / 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor,
                ),
              );
      }),
    );
  }
}
