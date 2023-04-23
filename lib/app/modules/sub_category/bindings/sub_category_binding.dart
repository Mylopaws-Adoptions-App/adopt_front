import 'package:get/get.dart';
import '../controllers/sub_category_controller.dart';

class PetFoodListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubCategoryController>(
      () => SubCategoryController(),
    );

  }
}
