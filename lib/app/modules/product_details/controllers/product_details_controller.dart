import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/server_response/product_details.dart';
import '../../../utils/utils.dart';

class ProductDetailsController extends GetxController {
  final sliderIndex = 0.obs;
  var isLoading = false.obs;
  ProductDetails productDetails = ProductDetails();

  @override
  void onInit() {
    super.onInit();
    getProductDetails(Get.arguments);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getProductDetails(int id) async {
    try {
      isLoading(true);
      await UserRepo.getInstance().getProductDetails(id).then((response) {
        productDetails = response!;

        isLoading(false);
      }, onError: (error) {
        isLoading(false);
        errorSnack(error);
      });
    } catch (e) {
      isLoading(false);
      errorSnack(e.toString());
    }
  }
}
