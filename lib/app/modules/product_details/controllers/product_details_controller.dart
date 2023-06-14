import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/server_response/product_details.dart';
import '../../../utils/utils.dart';

class ProductArgument {
   int? id;
  late  bool ?isAdded;
   int? cartId;
   int? productId;
  late  int? quantity;
  int? index;

  ProductArgument({
     this.id,
     this.isAdded,
     this.cartId,
     this.productId,
     this.quantity,
    this.index
  });
}

class ProductDetailsController extends GetxController {
  final sliderIndex = 0.obs;
  var isLoading = false.obs;
  var productDetails = ProductDetails().obs;
  var productArgument = ProductArgument().obs;

  var count = 1.obs;
  var isUpdate = false.obs;
  var cartId = 0.obs;
  RxInt? index;


  @override
  void onInit() {
    super.onInit();
    productArgument.value=Get.arguments;
    getProductDetails(productArgument.value.id??0);
    isUpdate.value =productArgument.value.isAdded!;
    count.value =productArgument.value.quantity!;
    index?.value =productArgument.value.index??0;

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
        productDetails.value = response!;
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
