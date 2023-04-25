// To parse this JSON data, do
//
//     final addAddressResponse = addAddressResponseFromJson(jsonString);

import 'dart:convert';

AddAddressResponse addAddressResponseFromJson(String str) => AddAddressResponse.fromJson(json.decode(str));

String addAddressResponseToJson(AddAddressResponse data) => json.encode(data.toJson());

class AddAddressResponse {
  AddAddressResponse({
    this.id,
    this.user,
    this.fullname,
    this.houseNo,
    this.address1,
    this.address2,
    this.zipCode,
    this.mobileNo,
    this.city,
    this.state,
    this.country,
    this.addressType,
  });

  int? id;
  String? user;
  String? fullname;
  String? houseNo;
  String? address1;
  dynamic address2;
  String? zipCode;
  String? mobileNo;
  String? city;
  String? state;
  String? country;
  String? addressType;

  factory AddAddressResponse.fromJson(Map<String, dynamic> json) => AddAddressResponse(
    id: json["id"],
    user: json["user"],
    fullname: json["fullname"],
    houseNo: json["house_no"],
    address1: json["address1"],
    address2: json["address2"],
    zipCode: json["zip_code"],
    mobileNo: json["mobile_no"],
    city: json["city"],
    state: json["state"],
    country: json["country"],
    addressType: json["address_type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "fullname": fullname,
    "house_no": houseNo,
    "address1": address1,
    "address2": address2,
    "zip_code": zipCode,
    "mobile_no": mobileNo,
    "city": city,
    "state": state,
    "country": country,
    "address_type": addressType,
  };
}
