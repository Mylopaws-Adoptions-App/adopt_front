import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../../../../Handlers/Edit_profile_handler.dart';
import '../../../app_theme/assets.dart';
import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/add_address.dart';
import '../../../core/models/local/argument_model.dart';
import '../../../core/models/server_response/address_list.dart';
import '../../../utils/utils.dart';
import '../views/add_address.dart';

class ManageAddressController extends GetxController {
  var isLoading = false.obs;
  var getData = false.obs;
  ScrollController scrollController = ScrollController();
  var isMoreLoading = false.obs;
  var addressListUrl = "".obs;
  var addressList = GetAddressList().obs;
  RxList<Result> getAddressList = <Result>[].obs;
  RxList<AddressArgument> addressArgument = <AddressArgument>[].obs;
  String addressId = "";
  var addressType = 0.obs;
  var isAddress = false.obs;
  EditProfile editProfile = Get.put(EditProfile());
  var addAddressResponse = AddAddressResponse().obs;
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
  FlutterSecureStorage _secu = FlutterSecureStorage();
  String MobileNUmber = "";

  @override
  void onInit() {
    super.onInit();
    getAddsList(isMore: false);
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (addressList.value.next != null) getAddsList(isMore: true);
      }
      editProfile.getDetails();
      getMobileNumber();
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  getMobileNumber() async {
    MobileNUmber = await _secu.read(key: 'mobile') ?? "";
    update();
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
          if (addressList.value.count! >= getAddressList.length) {
            getAddressList.addAll(r.results ?? []);
            var data = addressList.value.next.toString().split(".201").last;
            addressListUrl.value = "http://35.154.38.236:1337${data}";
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

  void openBottomSheet(BuildContext context, bool isUpdate,
      {UpdateAddressArgument? data}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return UpDateAddress(
          args: DialogArgument(
              title: isUpdate ? "Edit Address" : "Add Address",
              data: data,
              isUpdate: isUpdate,
              isAdded: false),
        );
      },
    );
  }

  void cleanData() {
    houseController.clear();
    areaController.clear();
    cityController.clear();
    zipController.clear();
    stateController.clear();
    countryController.clear();
    addressType(0);
  }

  void getAddressData(UpdateAddressArgument? data) {
    getData(false);

    addressId = data?.id.toString() ?? "";
    houseController.text = data?.houseNo ?? "";
    areaController.text = data?.address1 ?? "";
    cityController.text = data?.city ?? "";
    zipController.text = data?.zipCode ?? "";
    stateController.text = data?.state ?? "";
    countryController.text = data?.country ?? "";
    addressTypeList.forEach((element) => element.isSelected(false));

    if (data?.addressType == "1" ||
        data?.addressType == "2" ||
        data?.addressType == "3") {
      addressTypeList[int.parse(data?.addressType ?? "1") - 1].isSelected(true);
      addressType.value =
          addressTypeList[int.parse(data?.addressType ?? "1") - 1].type;
    }
    Future.delayed(Duration(milliseconds: 500));
    getData(true);
  }

  Future<void> manageAddress(bool isUpdate) async {
    try {
      isAddress(true);
      if (isUpdate) {
        await UserRepo.getInstance()
            .updateAddress(UpdateAddressArgument(
                id: addressId,
                fullName: editProfile.details[0]["name"],
                houseNo: houseController.text,
                address1: areaController.text,
                zipCode: zipController.text,
                mobileNo: editProfile.details[0]["username"],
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
      } else {
        await UserRepo.getInstance()
            .addAddress(UpdateAddressArgument(
                fullName: editProfile.details[0]["name"],
                houseNo: houseController.text,
                address1: areaController.text,
                zipCode: zipController.text,
                mobileNo: editProfile.details[0]["username"],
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
      }
    } catch (e) {
      isAddress(false);
      errorSnack(e.toString());
    }
  }
}
