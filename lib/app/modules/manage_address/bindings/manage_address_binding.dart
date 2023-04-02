import 'package:get/get.dart';

import '../controllers/manage_address_controller.dart';

class ManageAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManageAddressController>(
      () => ManageAddressController(),
    );
  }
}
