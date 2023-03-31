import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/server_response/adds_list.dart';
import '../../../core/models/server_response/productList.dart';
import '../../../utils/utils.dart';
import '../../market_place_home/controllers/market_place_home_controller.dart';

class SubCategoryController extends GetxController {
  //TODO: Implement MarketPlaceHomeController
  var isBanner = false.obs;
  var isProduct = false.obs;
  final count = 0.obs;
  final sliderIndex = 0.obs;
  AddsList addsList = AddsList();
  ProductList productList = ProductList();
  final TextEditingController searchController = TextEditingController();
  final MarketPlaceHomeController marketData =
      Get.find<MarketPlaceHomeController>();

  @override
  void onInit() {
    super.onInit();
    getAddsList().then((value) => getProductList());
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getAddsList() async {
    try {
      isBanner(false);
      await UserRepo.getInstance().getAddsList().then((response) {
        addsList = response!;

        isBanner(true);
      }, onError: (error) {
        isBanner(false);
        errorSnack(error);
      });
    } catch (e) {
      isBanner(false);
      errorSnack(e.toString());
    }
  }

  Future<void> getProductList() async {
    try {
      isProduct(false);
      await UserRepo.getInstance().getProductList(id: Get.arguments[1][Get.arguments[0]].id).then(
          (response) {
        productList = response!;

        isProduct(true);
      }, onError: (error) {
        isProduct(false);
        errorSnack(error);
      });
    } catch (e) {
      isProduct(false);
      errorSnack(e.toString());
    }
  }
}
