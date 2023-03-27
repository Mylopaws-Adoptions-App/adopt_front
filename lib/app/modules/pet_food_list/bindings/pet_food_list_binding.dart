import 'package:get/get.dart';

import '../controllers/pet_food_list_controller.dart';

class PetFoodListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PetFoodListController>(
      () => PetFoodListController(),
    );
  }
}
