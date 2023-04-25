import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_theme/assets.dart';
import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/add_address.dart';
import '../../../core/models/server_response/address_list.dart';
import '../../../utils/utils.dart';
import '../views/add_address.dart';

class AddressArgument {
  bool? isSelected;
  String? selectedAddress;

  AddressArgument({this.isSelected, this.selectedAddress});
}

class AddressType {
  String typeText;
  String icon;
  var isSelected = false.obs;
  int type;

  AddressType(
      {required this.type,
      required this.icon,
      bool isSelected = false,
      required this.typeText});
}

class UpdateAddressArgument {
  final String fullName;
  final String houseNo;
  final String address1;
  final String zipCode;
  final String mobileNo;
  final String city;
  final String state;
  final String country;
  final String addressType;

  UpdateAddressArgument({
    required this.fullName,
    required this.houseNo,
    required this.address1,
    required this.zipCode,
    required this.mobileNo,
    required this.city,
    required this.state,
    required this.country,
    required this.addressType,
  });
}

class ManageAddressController extends GetxController {
  var isLoading = false.obs;
  var isAddress = false.obs;
  ScrollController scrollController = ScrollController();
  var isMoreLoading = false.obs;
  var addressType = 0.obs;
  var addressListUrl = "".obs;
  var addressList = GetAddressList().obs;
  var addAddressResponse = AddAddressResponse().obs;
  RxList<Result> getAddressList = <Result>[].obs;
  RxList<AddressArgument> addressArgument = <AddressArgument>[].obs;
  RxList<AddressType> addressTypeList = <AddressType>[
    AddressType(
        typeText: "HOME", icon: AssetsString.home, isSelected: false, type: 1),
    AddressType(
        typeText: "WORK", icon: AssetsString.bag, isSelected: false, type: 2),
    AddressType(
        typeText: "OTHER", icon: AssetsString.bag, isSelected: false, type: 3),
  ].obs;
  final formKey = GlobalKey<FormState>();
  final TextEditingController houseController = TextEditingController();
  final TextEditingController areaController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController zipController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getAddsList(isMore: false);
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (addressList.value.next != null)
          getAddsList(isMore: true);
      }
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  String? validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return "Field can't be empty";
    }
    return null;
  }

  void cleanData(){
    houseController.clear();
    areaController.clear();
    cityController.clear();
    zipController.clear();
    stateController.clear();
    countryController.clear();
    addressType(0);

  }

  Future<void> getAddsList({required bool isMore}) async {
    try {
      isMore == true ? isMoreLoading(true) : isLoading(true);
      await UserRepo.getInstance()
          .getAddressList(
              fullUrl: addressListUrl.value == "" ? null : addressListUrl.value)
          .then((response) {
        response.fold((l) {
          isMore == true ? isMoreLoading(false) : isLoading(false);
        }, (r) {
          addressList.value = r;
          if (addressList.value.count! >=getAddressList.length) {
            getAddressList.addAll(r.results??[]);
            var data = addressList.value.next.toString().split(".201").last;
            addressListUrl.value = "http://65.0.57.201:1337${data}";
            appPrint(addressListUrl.value);
            for (int i = 0; i < addressList.value.results!.length; i++) {
              var data = addressList.value.results;
              addressArgument.add(AddressArgument(
                  isSelected: false,
                  selectedAddress:
                  "${data?[i].houseNo ?? ""}, ${data?[i].address1 ?? ""}, ${data?[i].city ?? ""}, ${data?[i].state ?? ""}, ${data?[i].country ?? ""}, (${data?[i].zipCode ?? ""}). "));
            }

          }

          appPrint("List_Length${addressArgument.length}");
        });
        isMore == true ? isMoreLoading(false) : isLoading(false);
      }, onError: (error) {
        isMore == true ? isMoreLoading(false) : isLoading(false);
        errorSnack(error);
      });
    } catch (e) {
      isMore == true ? isMoreLoading(false) : isLoading(false);
      errorSnack(e.toString());
    }
  }
  void openBottomSheet(BuildContext context,bool isUpdate) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return UpdateAddress( title:isUpdate?"Edit Address":"Add Address",);
      },
    );
  }

  Future<void> addAddress() async {
    try {
      isAddress(true);
      await UserRepo.getInstance()
          .addAddress(UpdateAddressArgument(
              fullName: "Yogesh Kumar",
              houseNo: houseController.text,
              address1: areaController.text,
              zipCode: zipController.text,
              mobileNo: "9845647658",
              city: cityController.text,
              state: stateController.text,
              country: countryController.text,
              addressType: addressType.value.toString()))
          .then((response) {
        response.fold((l) {
          isAddress(false);
        }, (r) {
          addAddressResponse.value = r;
        });
        isAddress(false);
      }, onError: (error) {
        isAddress(false);
        errorSnack(error);
      });
    } catch (e) {
      isAddress(false);
      errorSnack(e.toString());
    }
  }
}
