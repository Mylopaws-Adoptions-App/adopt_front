import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/server_response/adds_list.dart';
import '../../../core/models/server_response/productList.dart';
import '../../../utils/utils.dart';
import '../../market_place_home/controllers/market_place_home_controller.dart';
import '../views/filter_view.dart';

class SubCategoryController extends GetxController {
  //TODO: Implement MarketPlaceHomeController
  var isBanner = false.obs;
  var isProduct = false.obs;
  final count = 0.obs;
  final sliderIndex = 0.obs;
  var selectedValue = 0.obs;
  AddsList addsList = AddsList();
  ProductList productList = ProductList();
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final MarketPlaceHomeController marketData =
      Get.find<MarketPlaceHomeController>();
  final min = 100.0;
  final max = 1000.0;

  final currentRange = SfRangeValues(100.0, 1000.0).obs;

  List<ListedItem> filterOptions = [
    ListedItem(title: "Top Deal", isSelected: false, quantity: '105'),
    ListedItem(title: "Dinner", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
  ];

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
      await UserRepo.getInstance()
          .getProductList(id: Get.arguments[1][Get.arguments[0]].id)
          .then((response) {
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
