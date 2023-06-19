import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/cart_view.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../utils/utils.dart';

class CartController extends GetxController {
  var cartData = CartData().obs;
  var isCart = false.obs;
  var result = "".obs;

  @override
  void onInit() {
    super.onInit();
    getCartList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getCartList() async {
    try {
      await UserRepo.getInstance().cartList().then((response) {
        response.fold((l) {
          isCart(false);
        }, (r) {
          cartData.value = r;
        });

        isCart(true);
      }, onError: (error) {
        isCart(false);
        errorSnack(error);
      });
    } catch (e) {
      isCart(false);
      errorSnack(e.toString());
    }
  }
}
