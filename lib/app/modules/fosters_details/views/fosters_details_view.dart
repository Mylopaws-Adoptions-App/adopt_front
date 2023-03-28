import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import '../../../app_theme/assets.dart';
import '../../../app_theme/colors.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_slider/app_slider.dart';
import '../controllers/fosters_details_controller.dart';

class FostersDetailsView extends GetView<FostersDetailsController> {
  const FostersDetailsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: LopawsAppBar(
            appBarType: BarType.normal,
            titleText: "Fosters",
            actionIcon: [
              AssetsString.sort,
              AssetsString.filter,
              AssetsString.search
            ]),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(vertical: Get.height * 0.03),
                  child: Obx(
                    () => AppSlider(
                      itemCount: controller.bannerList.length,
                      onPageChanged: (index, reason) {
                        controller.sliderIndex.value = index;
                      },
                      currentIndex: controller.sliderIndex.value,
                      items: controller.bannerList.map((imageUrl) {
                        return Builder(
                          builder: (BuildContext context) {
                            return AspectRatio(
                              aspectRatio: 2.75 / 1,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: DefaultImage(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    ),
                  )),
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: Get.width * 0.05),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Get.height * 0.01),
                              child: Text(
                                "Dr. Yusuf Murtaza",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Get.height * 0.005),
                              child: Row(
                                children: [
                                  DefaultImage(
                                    AssetsString.star,
                                    height: 15,
                                    width: 15,
                                  ),
                                  Text(
                                    " 4.8",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Get.height * 0.005),
                              child: Text(
                                "National Institute of Vets",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.brandName),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Get.height * 0.005),
                              child: Text(
                                "10+ year Experience ",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.brandName),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Get.height * 0.01),
                              child: Row(
                                children: [
                                  Text(
                                    "1000",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.purple),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: Get.width * 0.03),
                                    child: Container(
                                      height: 6,
                                      width: 6,
                                      decoration: BoxDecoration(
                                          color: AppColors.purple,
                                          shape: BoxShape.circle),
                                    ),
                                  ),
                                  Text(
                                    "60 min",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.purple),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Get.height * 0.015),
                              child: Text(
                                "View Details",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.purple),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(
                              height: 100,
                              width: 100,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.network(
                                  "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1170&q=80",
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: Get.height * 0.03),
                              child: Container(
                                decoration: BoxDecoration(
                                    color: AppColors.purple,
                                    borderRadius: BorderRadius.circular(5)),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: Get.width * 0.04,
                                      vertical: Get.height * 0.01),
                                  child: Center(
                                      child: Text(
                                    "Book",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: AppColors.appWhite),
                                  )),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Divider();
                },
              )
            ],
          ),
        ));
  }
}
