import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/cart_view.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../utils/utils.dart';

class CartController extends GetxController {

  CartData cartData = CartData();

  @override
  void onInit() {
    super.onInit();
    cartData=Get.arguments;
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

}
