// To parse this JSON data, do
//
//     final getAddressList = getAddressListFromJson(jsonString);

import 'dart:convert';

GetAddressList getAddressListFromJson(String str) => GetAddressList.fromJson(json.decode(str));

String getAddressListToJson(GetAddressList data) => json.encode(data.toJson());

class GetAddressList {
  GetAddressList({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  int? count;
  dynamic next;
  dynamic previous;
  List<Result>? results;

  factory GetAddressList.fromJson(Map<String, dynamic> json) => GetAddressList(
    count: json["count"],
    next: json["next"],
    previous: json["previous"],
    results: json["results"] == null ? [] : List<Result>.from(json["results"]!.map((x) => Result.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "count": count,
    "next": next,
    "previous": previous,
    "results": results == null ? [] : List<dynamic>.from(results!.map((x) => x.toJson())),
  };
}

class Result {
  Result({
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

  factory Result.fromJson(Map<String, dynamic> json) => Result(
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
