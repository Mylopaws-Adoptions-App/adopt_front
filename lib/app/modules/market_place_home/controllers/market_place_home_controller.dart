import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/core/api_service/repo/user_repo.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../core/models/server_response/cart_view.dart';
import '../../../core/models/server_response/category_list.dart';
import '../../../utils/utils.dart';
import '../../sub_category/controllers/sub_category_controller.dart';

class MarketPlaceHomeController extends GetxController {
  var isDataLoading = true.obs;
  var searchedData = "".obs;
  var isCart = false.obs;
  var cartData = CartData().obs;
  RxList<int> cartIdForDelete = <int>[].obs;
  RxList<int> cartId = <int>[].obs;
  RxList<Result> itemList = <Result>[].obs;
  CategoryList categoryList = CategoryList();
  final TextEditingController searchController = TextEditingController();

  @override
  Future<void> onInit() async {
    super.onInit();
    await Get.delete<SubCategoryController>();
    getCategoryList();
    getCartList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    WidgetsBinding.instance.removeObserver;
    super.dispose();
  }

  Future<void> reloadData() async {
    getCategoryList();
    getCartList();
    if (Get.isRegistered<SubCategoryController>()) {
      await Get.delete<SubCategoryController>();
    }
  }

  void filterList(String searchQuery) {
    itemList.value = categoryList.results
            ?.where((element) => element.parent == null)
            .toList() ??
        [];
    if (searchQuery.isNotEmpty) {
      itemList.retainWhere((item) =>
          item.name!.toLowerCase().contains(searchQuery.toLowerCase()) ||
          item.name!.toLowerCase().contains(searchQuery.toLowerCase()));
    } else {
      itemList.clear();
      itemList.value = categoryList.results
              ?.where((element) => element.parent == null)
              .toList() ??
          [];
    }
  }

  Future<void> getCategoryList() async {
    try {
      isDataLoading(true);
      await UserRepo.getInstance().getCategoryList().then((response) {
        categoryList = response!;
        itemList.value = categoryList.results
                ?.where((element) => element.parent == null)
                .toList() ??
            [];
        isDataLoading(false);
      }, onError: (error) {
        isDataLoading(false);
        errorSnack(error);
      });
    } catch (e) {
      isDataLoading(false);
      errorSnack(e.toString());
    }
  }

  Future<CartData> getCartList({String? coupon}) async {
    try {
      await UserRepo.getInstance().cartList(coupon: coupon).then((response) {
        response.fold((l) {
          isCart(false);
        }, (r) {
          cartData.value = r;

          for (int i = 0; i < r.orderItems!.length; i++) {
            if (!cartIdForDelete.contains(r.orderItems![i].id)) {
              cartIdForDelete.add(r.orderItems?[i].id);
              cartId.add(r.orderItems?[i].id);
            }
          }

          isCart(true);
          update();
          return cartData.value;
        });
      }, onError: (error) {
        isCart(false);
        errorSnack(error);
      });
    } catch (e) {
      isCart(false);
      errorSnack(e.toString());
    }
    return cartData.value;
  }
}
