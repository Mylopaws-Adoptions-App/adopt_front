import 'package:get/get.dart';
import '../modules/market_place_home/controllers/market_place_home_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MarketPlaceHomeController>(() => MarketPlaceHomeController());
  }
}
