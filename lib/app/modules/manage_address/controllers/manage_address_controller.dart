import 'package:get/get.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/server_response/address_list.dart';
import '../../../utils/utils.dart';

class AddressArgument {
  bool? isSelected;
  String? selectedAddress;

  AddressArgument({this.isSelected, this.selectedAddress});
}

class ManageAddressController extends GetxController {
  var isLoading = false.obs;
  var addressList = GetAddressList().obs;
  RxList<AddressArgument> addressArgument = <AddressArgument>[].obs;

  @override
  void onInit() {
    super.onInit();
    getAddsList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getAddsList() async {
    try {
      isLoading(true);
      await UserRepo.getInstance().getAddressList().then((response) {
        response.fold((l) {
          isLoading(false);
        }, (r) {
          addressList.value = r;

          for (int i = 0; i < addressList.value.results!.length; i++) {
            var data = addressList.value.results;
            addressArgument.add(AddressArgument(
                isSelected: false,
                selectedAddress:
                    "${data?[i].houseNo ?? ""}, ${data?[i].address1 ?? ""}, ${data?[i].city ?? ""}, ${data?[i].state ?? ""}, ${data?[i].country ?? ""}, (${data?[i].zipCode ?? ""}). "));
          }
        });
        isLoading(false);
      }, onError: (error) {
        isLoading(false);
        errorSnack(error);
      });
    } catch (e) {
      isLoading(false);
      errorSnack(e.toString());
    }
  }
}
