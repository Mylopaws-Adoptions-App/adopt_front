import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/string.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/category_list.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/productList.dart'
    as product;
import 'package:mylos_adoption_app/app/reusable/app_slider/app_slider.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import '../../../app_theme/assets.dart';
import '../../../app_theme/colors.dart';
import '../../../constants/get_size.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../routes/app_pages.dart';
import '../controllers/sub_category_controller.dart';

class SubCategory extends GetView<SubCategoryController> {
  const SubCategory({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double itemHeight = (Get.height - kToolbarHeight - 24) / 2.2;
    final double itemWidth = Get.width / 2;

    var item = controller.marketData.categoryList.results!
        .where((element) => element.parent != null)
        .toList();

    var selectedItem = item
        .where((element) => element.parent == Get.arguments[1][Get.arguments[0]].id)
        .toList();
    return Scaffold(
        appBar: LopawsAppBar(
            appBarType: BarType.normal,
            titleText: Get.arguments[1][Get.arguments[0]].name,
            actionIcon: [AssetsString.filter, AssetsString.search]),
        body: Stack(
          children: [
            SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  selectedItem.length == 0
                      ? SizedBox(
                          height: Get.height * 0.04,
                        )
                      : SizedBox(
                          height: Get.height * 0.15,
                          child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: selectedItem.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, i) {
                                return _filterOption(i, selectedItem);
                              }),
                        ),
                  Obx(() {
                    if (controller.isBanner.isTrue) {
                      return AppSlider(
                        itemCount: controller.addsList.results?.length ?? 0,
                        items: controller.addsList.results?.map((imageUrl) {
                          return Builder(
                            builder: (BuildContext context) {
                              return AspectRatio(
                                aspectRatio: 2.75 / 1,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: Image.network(
                                    imageUrl.image ?? "",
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
                        currentIndex: controller.sliderIndex.value,
                      );
                    } else {
                      return Center(child: CircularProgressIndicator());
                    }
                  }),
                  Obx(() {
                    if (controller.isProduct.isTrue) {
                      return controller.productList.count == 0
                          ? Container(
                              height: Get.height / 2,
                              width: Get.width,
                              child:
                                  Center(child: Text("product not available")))
                          : GridView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: (itemWidth / itemHeight),
                              ),
                              itemCount: controller.productList.count,
                              itemBuilder: (context, index) {
                                return _product(
                                    index, controller.productList.results);
                              },
                            );
                    } else {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                  })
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
                            child: DefaultImage(
                              AssetsString.cart,
                              height: 20,
                              width: 20,
                            ),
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

  InkWell _product(
    int i,
    List<product.Result>? results,
  ) {
    return InkWell(
        onTap: () {
          Get.toNamed(Routes.PRODUCT_DETAILS, arguments: results?[i].id);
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
                      aspectRatio: 1 / 0.9,
                      child: DefaultImage(
                        results?[i].productImg ?? "",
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
                          results?[i].brandName ?? emptyString,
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
                          results?[i].categoryName ?? emptyString,
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: Get.height * 0.005),
                        child: Text(
                          "${results?[i].weight} ${results?[i].weightUnitName}",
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
                              "₹${results?[i].price ?? emptyString}",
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

  Widget _filterOption(int i, List<Result>? results) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: Get.height * 0.01,
        horizontal: Get.height * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(results?[i].categoryImg ?? ""),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: Get.height * 0.01),
            child: SizedBox(
              width: 60,
              child: Text(
                results?[i].name ?? "",
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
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
          child: DefaultImage(
            AssetsString.back,
            margin: EdgeInsets.all(10),
          ),
        ),
        title: Text(
          "Pet Food",
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
