import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/core/api_service/repo/user_repo.dart';
import '../../../core/models/server_response/category_list.dart';
import '../../../utils/utils.dart';

class MarketPlaceHomeController extends GetxController {
  var isDataLoading = true.obs;
  CategoryList categoryList = CategoryList();
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getCategoryList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getCategoryList() async {
    try {
      isDataLoading(true);
      await UserRepo.getInstance().getCategoryList().then((response) {
        categoryList = response!;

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
}
