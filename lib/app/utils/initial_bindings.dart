import 'package:get/get.dart';
import '../../Handlers/Edit_profile_handler.dart';
import '../../Handlers/edit_pet_handler.dart';
import '../modules/market_place_home/controllers/market_place_home_controller.dart';
import '../modules/no_address/controllers/no_address_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MarketPlaceHomeController>(() => MarketPlaceHomeController());
    Get.lazyPut<NoAddressController>(
      () => NoAddressController(),
    );
    Get.lazyPut<EditPetController>(
      () => EditPetController(),
    );
    Get.lazyPut<EditProfile>(
      () => EditProfile(),
    );
  }
}
