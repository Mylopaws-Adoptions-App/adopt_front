import 'package:get/get.dart';

class CouponsController extends GetxController {
  var selectedValue = 1.obs;
  List<Coupons> couponList = [
    Coupons(
        id: 1,
        coupon: "GHJUTFDT",
        intro: "Some explanation of the code",
        value: "SAVE ₹999",
        validity: "Valid from Date X to Date Y"),
    Coupons(
        id: 2,
        coupon: "TY537FHJ",
        intro: "Some explanation of the code",
        value: "SAVE ₹999",
        validity: "Valid from Date X to Date Y"),
    Coupons(
        id: 3,
        coupon: "L6JKIRNJ",
        intro: "Some explanation of the code",
        value: "SAVE ₹999",
        validity: "Valid from Date X to Date Y"),
  ];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}

class Coupons {
  final String coupon;
  final String intro;
  final String value;
  final String validity;
  final int id;

  Coupons({
    required this.coupon,
    required this.intro,
    required this.value,
    required this.validity,
    required this.id,
  });
}
