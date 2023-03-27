import 'package:get/get.dart';

import '../controllers/market_place_home_controller.dart';

class MarketPlaceHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MarketPlaceHomeController>(
      () => MarketPlaceHomeController(),
    );
  }
}
