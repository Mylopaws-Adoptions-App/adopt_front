import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/string.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/category_list.dart';
import 'package:mylos_adoption_app/app/reusable/global_widget.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import 'package:shimmer/shimmer.dart';

import '../../../app_theme/assets.dart';
import '../../../app_theme/colors.dart';
import '../../../constants/get_size.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_field/searchField.dart';
import '../../../reusable/generated_scaffold.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/utils.dart';
import '../../sub_category/controllers/sub_category_controller.dart';
import '../controllers/market_place_home_controller.dart';

class MarketPlaceHomeView extends GetView<MarketPlaceHomeController> {
  MarketPlaceHomeView({Key? key}) : super(key: key);

  MarketPlaceHomeController marketPlaceHomeController =
      Get.put(MarketPlaceHomeController());

  @override
  Widget build(BuildContext context) {
    return appScaffold(
        appBar: LopawsAppBar(
            appBarType: BarType.normal,
            leadingWidget: SizedBox.shrink(),
            centerTitle: true,
            titleText: "Marketplace",
            actionWidget: [
              IconButton(
                  onPressed: () {
                    if (marketPlaceHomeController.isCart.value) {
                      if (Get.isRegistered<SubCategoryController>()) {
                        Get.toNamed(Routes.CART,
                            arguments:
                                marketPlaceHomeController.cartData.value);
                      } else {
                        Get.put(SubCategoryController());
                        Future.delayed(Duration(seconds: 1), () {
                          Get.toNamed(Routes.CART,
                              arguments:
                                  marketPlaceHomeController.cartData.value);
                        });
                      }
                    } else {
                      errorSnack("please add product to the cart");
                    }
                  },
                  icon: Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      size: 25,
                      color: AppColors.purple,
                    ),
                  ))
            ]),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: W.w6),
            child: Column(
              children: [
                SearchField(
                    controller: controller.searchController,
                    onChanged: controller.filterList,
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.black,
                    ),
                    lableText: "Search for services and pet essentials"),
                Obx(() {
                  if (controller.isDataLoading.isTrue) {
                    return _categoryList(4,
                        itemBuilder: (context, index) => SimmerLoading());
                  } else {
                    if (controller.itemList.isNotEmpty) {
                      return _categoryList(
                        controller.itemList.length,
                        itemBuilder: (context, index) {
                          if (controller.itemList[index].parent != null) {
                            return SizedBox.shrink();
                          } else {
                            return _marketPlaceBox(index, controller.itemList);
                          }
                        },
                      );
                    } else {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height / 1.3,
                        child: Center(
                            child: AppText(
                          "There are no Search data for now",
                          style: inter.get12.purple.w600,
                        )),
                      );
                    }
                  }
                })
              ],
            ),
          ),
        ));
  }

  Padding _categoryList(int? itemCount,
      {required Widget? Function(BuildContext, int) itemBuilder}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.height * 0.02),
      child: GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: W.w7, mainAxisSpacing: W.w7),
          itemCount: itemCount,
          itemBuilder: itemBuilder),
    );
  }

  Widget SimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Color(0xffE6E6E6),
      highlightColor: AppColors.appGrey.withOpacity(0.2),
      child: Container(
        height: H.h20,
        width: W.w40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: Color(0xffE6E6E6),
        ),
      ),
    );
  }

  Widget _marketPlaceBox(int i, List<Result> item) {
    return InkWell(
      onTap: () async {
        if (Get.isRegistered<SubCategoryController>()) {
          await Get.delete<SubCategoryController>();
          Get.toNamed(Routes.PET_FOOD_LIST, arguments: [i, item]);
        } else {
          Get.put(SubCategoryController());
          Get.toNamed(Routes.PET_FOOD_LIST, arguments: [i, item]);
        }
      },
      child: Stack(
        children: [
          Container(
              height: H.h20,
              width: W.w40,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(20)),
              child: DefaultImage(
                item[i].categoryImg,
                borderRadius: BorderRadius.circular(20),
              )),
          Container(
            decoration: BoxDecoration(
                color: AppColors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(20)),
            child: Center(
                child: Text(
              item[i].name ?? emptyString,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500),
            )),
          ),
          Align(
              alignment: Alignment.bottomRight,
              child:
                  SizedBox(height: 100, child: Image.asset(AssetsString.wive)))
        ],
      ),
    );
  }
}
