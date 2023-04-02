import 'package:get/get.dart';

import '../controllers/no_address_controller.dart';

class NoAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NoAddressController>(
      () => NoAddressController(),
    );
  }
}
