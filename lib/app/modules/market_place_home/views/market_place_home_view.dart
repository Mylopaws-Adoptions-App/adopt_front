import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/string.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/category_list.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../../app_theme/assets.dart';
import '../../../app_theme/colors.dart';
import '../../../constants/get_size.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_field/searchField.dart';
import '../../../routes/app_pages.dart';
import '../../no_address/views/no_address_view.dart';
import '../controllers/market_place_home_controller.dart';

class MarketPlaceHomeView extends GetView<MarketPlaceHomeController> {
  MarketPlaceHomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          leadingWidget: SizedBox.shrink(),
          centerTitle: true,
          titleText: "Marketplace",
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: W.w6),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                SearchField(
                    controller: controller.searchController,
                    lableText: "Search for services and pet essentials"),
                ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Routes.CART);
                    },
                    child: Text("Cart")),
                ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Routes.COUPONS);
                    },
                    child: Text("Coupons")),
                ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Routes.PAST_ORDERS);
                    },
                    child: Text("Past Orders")),
                ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Routes.MANAGE_ADDRESS);
                    },
                    child: Text("Manage Address")),
                ElevatedButton(
                    onPressed: () {
                      showDialog(
                          context: context,
                          builder: (context) =>
                              NoAddressView()

                      );
                    },
                    child: Text("No Address Dialog")),
                Obx(() {
                  if (controller.isDataLoading.isTrue) {
                    return _categoryList(4,
                        itemBuilder: (context, index) => SimmerLoading());
                  } else {
                    var item = controller.categoryList.results!
                        .where((element) => element.parent == null)
                        .toList();
                    return _categoryList(
                      item.length,
                      itemBuilder: (context, index) {
                        if (item[index].parent != null) {
                          return SizedBox.shrink();
                        } else {
                          return _marketPlaceBox(index, item);
                        }
                      },
                    );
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
      onTap: () {
        Get.toNamed(Routes.PET_FOOD_LIST, arguments: [i, item]);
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
