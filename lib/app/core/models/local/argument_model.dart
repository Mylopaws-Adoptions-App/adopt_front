import 'package:get/get.dart';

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

  AddressType({required this.type, required this.icon, bool isSelected = false, required this.typeText});
}

class ChipData {
  final String id;
  final String content;
  final String? type;
  final String? queryStartDate;
  final String? queryEndDate;

  ChipData({required this.id, required this.content, this.type, this.queryStartDate, this.queryEndDate});
}

class UpdateAddressArgument {
  final String? id;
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
    this.id,
  });
}

class DialogArgument {
  final String title;
  final bool isUpdate;
  final UpdateAddressArgument? data;
  bool isAdded;

  DialogArgument({
    required this.title,
    required this.isUpdate,
    required this.data,
    required this.isAdded,
  });
}
