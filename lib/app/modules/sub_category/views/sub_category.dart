import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/string.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/productList.dart'
    as product;
import 'package:mylos_adoption_app/app/reusable/app_slider/app_slider.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import 'package:mylos_adoption_app/app/utils/utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shimmer/shimmer.dart';

import '../../../app_theme/assets.dart';
import '../../../app_theme/colors.dart';
import '../../../constants/get_size.dart';
import '../../../core/api_service/repo/user_repo.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_field/searchField.dart';
import '../../../reusable/app_icon/custom_icon.dart';
import '../../../reusable/generated_scaffold.dart';
import '../../../reusable/global_widget.dart';
import '../../../routes/app_pages.dart';
import '../../product_details/controllers/product_details_controller.dart';
import '../controllers/sub_category_controller.dart';
import 'filter_view.dart';

class SubCategory extends GetView<SubCategoryController> {
  const SubCategory({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double itemHeight = (Get.height - kToolbarHeight - 24) / 2.2;
    final double itemWidth = Get.width / 2.25;

    return appScaffold(
        appBar: _appBar(context),
        body: Stack(
          children: [
            SmartRefresher(
              enablePullDown: true,
              controller: controller.refreshController,
              header: refreshIndicator(),
              onRefresh: () async => controller.reloadData(),
              child: ListView(
                physics: BouncingScrollPhysics(),
                children: [
                  Obx(() {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        children: [
                          controller.selectedItem.length == 0
                              ? SizedBox(
                                  height: Get.height * 0.04,
                                )
                              : SizedBox(
                                  height: Get.height * 0.15,
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: controller.selectedItem.length,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, i) {
                                        return InkWell(onTap: () async {
                                          if (controller
                                                  .selectedItem[i].isSelected ==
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
                                                            .selectedItem[i].id)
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
                                            controller.catSelected.value = true;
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
                                                            .selectedItem[i].id)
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
                                        }, child: GetBuilder(builder:
                                            (SubCategoryController
                                                subCategoryController) {
                                          return Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: Get.height * 0.01,
                                              horizontal: Get.height * 0.02,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Container(
                                                  height: 70,
                                                  width: 70,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: controller
                                                                .selectedItem[i]
                                                                .isSelected ==
                                                            true
                                                        ? AppColors.purple
                                                        : AppColors.trans,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            5.0),
                                                    child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(60),
                                                        child: Image.network(
                                                          controller
                                                                  .selectedItem[
                                                                      0]
                                                                  .categoryImg ??
                                                              "",
                                                          fit: BoxFit.fill,
                                                        )),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical:
                                                          Get.height * 0.01),
                                                  child: SizedBox(
                                                    width: 60,
                                                    child: Text(
                                                      controller.selectedItem[i]
                                                              .name ??
                                                          "",
                                                      textAlign:
                                                          TextAlign.center,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        }));
                                      }),
                                ),
                        ],
                      ),
                    );
                  }),
                  _addBanner(),
                  _productList(itemWidth, itemHeight)
                ],
              ),
            ),
            _cartView()
          ],
        ),

    );
  }

  Widget _cartView() {
    return Obx(() {
      if (controller.isCart.isTrue) {
        var itemLength = 0.obs;
        itemLength.value = controller.cartData.value.orderItems?.length ?? 0;

        return Align(
          alignment: Alignment.bottomCenter,
          child: InkWell(
            onTap: () {
              if (controller.cartData.value.orderItems!.isNotEmpty) {
                Get.toNamed(Routes.CART, arguments: controller.cartData.value);
              }
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              height: itemLength == 0 ? 0.0 : Get.height * 0.08,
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
                                  text:
                                      '(${controller.cartData.value.orderItems?.length ?? 0} item)',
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
                        "₹${controller.cartData.value.payableAmount ?? 00.00}",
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
          ),
        );
      } else {
        return Empty();
      }
    });
  }

  Widget _productList(double itemWidth, double itemHeight) {
    return Obx(() {
      if (controller.isProduct.isTrue) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          for (int i = 0; i <= controller.productResult.length; i++) {
            controller.isAdded.add(false);
            controller.productCount.add(1);
            controller.cartId.add(0);
          }
        });
        return controller.productResult.length == 0
            ? Container(
                height: Get.height / 2,
                width: Get.width,
                child: Center(
                    child: Text(
                  "There are no product yet",
                  style: inter.get14.purple.w500.space03,
                )))
            : Padding(
              padding:  controller.isCart.isTrue? EdgeInsets.only(bottom:Get.height * 0.085):EdgeInsets.zero,
              child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: (itemWidth / itemHeight),
                  ),
                  itemCount: controller.productResult.length,
                  itemBuilder: (context, index) {
                    return _product(
                        index,
                        controller.productResult,
                        controller.isAdded,
                        controller.productCount,
                        controller.cartId);
                  },
                ),
            );
      } else {
        return _productSimmer(itemWidth, itemHeight);
        ;
      }
    });
  }

  GridView _productSimmer(double itemWidth, double itemHeight) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: (itemWidth / itemHeight),
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Color(0xffE6E6E6),
          highlightColor: AppColors.appGrey.withOpacity(0.2),
          child: Container(
            height: H.h20,
            width: W.w40,
            decoration: BoxDecoration(
              color: AppColors.appGrey.withOpacity(0.2),
              border: Border(
                top: BorderSide(
                  color: AppColors.skyGrey,
                  width: 1,
                ),
                right: BorderSide(
                  color: AppColors.skyGrey,
                  width: 1,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _addBanner() {
    return Obx(() {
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
        return _addSimmer();
      }
    });
  }

  AppBar _appBar(BuildContext context) {
    return LopawsAppBar(
        appBarType: BarType.normal,
        content: Obx(
          () => controller.isSearchBar.isTrue
              ? SearchField(
                  controller: controller.searchController,
                  onChanged: controller.filterList,
                  suffixIcon: IconButton(
                    onPressed: () {
                      controller.isSearchBar(false);
                    },
                    icon: Icon(
                      Icons.close,
                      color: AppColors.purple,
                    ),
                  ),
                  lableText: "Search for catagory")
              : Text(Get.arguments[1][Get.arguments[0]].name ?? ""),
        ),
        actionWidget: [
          ImageButton(
              path: AssetsString.filter,
              onPressed: () {
                showModalBottomSheet(
                    context: context,
                    backgroundColor: AppColors.white,
                    isScrollControlled: true,
                    builder: (context) => FilterView());
              }),
          Obx(() {
            if (controller.isSearchBar.isFalse) {
              return ImageButton(
                  path: AssetsString.search,
                  onPressed: () {
                    controller.isSearchBar(true);
                  });
            } else {
              return SizedBox.shrink();
            }
          })
        ]);
  }

  Widget _product(
    int i,
    List<product.Result>? results,
    RxList isAdded,
    RxList<int> productCount,
    RxList<int> cartId,
  ) {
    return Container(
      height: H.h20,
      width: W.w40,
      decoration:
          BoxDecoration(border: Border.all(color: AppColors.skyGrey, width: 1)),
      child: Padding(
        padding: EdgeInsets.only(
          top: Get.height * 0.02,
          right: Get.width * 0.04,
          left: Get.width * 0.04,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                Get.toNamed(Routes.PRODUCT_DETAILS,
                    arguments: ProductArgument(
                        id: results?[i].id ?? 0,
                        quantity: productCount[i],
                        cartId: cartId[i],
                        isAdded: isAdded[i],
                        productId: results?[i].id ?? 0,
                        index: i));
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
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
                          borderRadius: BorderRadius.circular(5),
                        )),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: Get.height * 0.02,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.01),
                            child: Text(
                              results?[i].brandName ?? emptyString,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.lightGrey),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.005),
                            child: SizedBox(
                              height: Get.height * 0.05,
                              child: Text(
                                results?[i].name ?? emptyString,
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.005),
                            child: Text(
                              "${results?[i].weight} ${results?[i].weightUnitName}",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.lightGrey),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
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
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Obx(() {
                    if (isAdded[i] == true) {
                      return _updateButton(productCount, i, onMin: () {
                        if (productCount[i] <= 1) {
                          isAdded[i] = false;
                          controller
                              .deleteCartItem(cartId[i].toString())
                              .then((value) => controller.getCartList());
                        } else {
                          productCount[i] = productCount[i] - 1;
                          controller
                              .updateCartItem(cartId[i].toString(),
                                  productId: results?[i].id.toString(),
                                  quantity: productCount[i].toString())
                              .then((value) => controller.getCartList());
                        }
                      }, onPlus: () {
                        productCount[i] = productCount[i] + 1;
                        controller
                            .updateCartItem(cartId[i].toString(),
                                productId: results?[i].id.toString(),
                                quantity: productCount[i].toString())
                            .then((value) => controller.getCartList());
                      });
                    } else {
                      return _addButton(results, i, isAdded, onTap: () {
                        controller
                            .addToCart(results?[i].id ?? 0, 1)
                            .then((value) {
                          cartId[i] = controller.cartResponse.id ?? 0;
                          isAdded[i] = true;
                          controller.getCartList();
                        });
                      });
                    }
                  })
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _updateButton(
    RxList<int> productCount,
    int i, {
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
            productCount[i].toString(),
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
      List<product.Result>? results, int i, RxList<dynamic> isAdded,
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

class _addSimmer extends StatelessWidget {
  const _addSimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Shimmer.fromColors(
            baseColor: Color(0xffE6E6E6),
            highlightColor: AppColors.appGrey.withOpacity(0.2),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: AspectRatio(
                aspectRatio: 2.75 / 1,
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      color: Colors.white,
                    )),
              ),
            )),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Shimmer.fromColors(
            baseColor: Color(0xffE6E6E6),
            highlightColor: AppColors.appGrey.withOpacity(0.2),
            child: Container(
              width: 14.0,
              height: 14.0,
              margin: EdgeInsets.symmetric(horizontal: 14.0 / 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.smokeGray,
              ),
            ),
          ),
        )
      ],
    );
  }
}
