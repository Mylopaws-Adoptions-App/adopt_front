import 'package:get/get.dart';

import '../controllers/fosters_details_controller.dart';

class FostersDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FostersDetailsController>(
      () => FostersDetailsController(),
    );
  }
}
