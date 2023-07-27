import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/assets.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/modules/cart/views/widget/success_screen.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import 'package:mylos_adoption_app/app/utils/utils.dart';
import 'package:paytm_allinonesdk/paytm_allinonesdk.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_button/app_button.dart';
import '../../../reusable/app_icon/custom_icon.dart';
import '../../../reusable/generated_scaffold.dart';
import '../../../reusable/global_widget.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/remote_config.dart';
import '../../sub_category/controllers/sub_category_controller.dart';

class CartView extends GetView<SubCategoryController> {
  const CartView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final couponController = TextEditingController();
    String? _validateInput(String? value) {
      if (value == null || value.isEmpty) {
        return 'Please enter coupons code';
      }
      return null;
    }

    var couponApplied = false.obs;
    String coupon = "";
    final remoteConfig = FirebaseRemoteConfigService();
    return WillPopScope(
      onWillPop: () async {
        _showDialog(context);
        return true;
      },
      child: appScaffold(
          appBar: LopawsAppBar(
            leadingWidget: ImageButton(
                path: AssetsString.back,
                onPressed: () {
                  _showDialog(context);
                }),
            appBarType: BarType.normal,
            centerTitle: true,
            titleText: "Cart",
          ),
          body: Obx(() {
            if (controller.isCart.isTrue) {
              // return SuccessScreen(success: false,);
              return SmartRefresher(
                enablePullDown: true,
                controller: controller.cartRefreshController,
                header: refreshIndicator(),
                onRefresh: () async => controller.refreshCartData(),
                child: ListView(
                  children: [
                    Column(
                      children: [
                        Obx(
                          () => controller.isCoupon.isTrue
                              ? Form(
                                  key: controller.formKey,
                                  child: couponApplied.isFalse
                                      ? Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: Get.width * 0.06),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                  child: TextFormField(
                                                controller: couponController,
                                                validator: _validateInput,
                                                maxLength: 10,
                                                onChanged: (value) {
                                                  coupon = value ?? "";
                                                },
                                                readOnly: !couponApplied.isFalse
                                                    ? true
                                                    : false,
                                                decoration: InputDecoration(
                                                  counterText: "",
                                                  enabledBorder:
                                                      UnderlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color:
                                                            AppColors.purple),
                                                  ),
                                                  focusedBorder:
                                                      UnderlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color:
                                                            AppColors.purple),
                                                  ),
                                                ),
                                              )),
                                              if (couponApplied.isFalse)
                                                Row(
                                                  children: [
                                                    Button(
                                                      "Apply ",
                                                      onTap: () {
                                                        if (controller.formKey
                                                            .currentState!
                                                            .validate()) {
                                                          controller
                                                              .getCartList(
                                                                  coupon:
                                                                      couponController
                                                                          .text)
                                                              .then((value) {
                                                            if (value.discountCouponAmount ==
                                                                    null ||
                                                                value.discountCouponAmount ==
                                                                    0) {
                                                              Get.snackbar(
                                                                "Error",
                                                                "Wrong coupon code entered",
                                                                snackPosition:
                                                                    SnackPosition
                                                                        .BOTTOM,
                                                                backgroundColor:
                                                                    AppColors
                                                                        .red,
                                                                borderRadius:
                                                                    20,
                                                                margin:
                                                                    EdgeInsets
                                                                        .all(
                                                                            15),
                                                                colorText:
                                                                    Colors
                                                                        .white,
                                                                duration:
                                                                    Duration(
                                                                        seconds:
                                                                            2),
                                                                isDismissible:
                                                                    true,
                                                                dismissDirection:
                                                                    DismissDirection
                                                                        .horizontal,
                                                                forwardAnimationCurve:
                                                                    Curves
                                                                        .easeOutBack,
                                                              );
                                                            } else {
                                                              Get.snackbar(
                                                                "Success",
                                                                "Successfully applied coupon",
                                                                snackPosition:
                                                                    SnackPosition
                                                                        .BOTTOM,
                                                                backgroundColor:
                                                                    AppColors
                                                                        .green,
                                                                borderRadius:
                                                                    20,
                                                                margin:
                                                                    EdgeInsets
                                                                        .all(
                                                                            15),
                                                                colorText:
                                                                    Colors
                                                                        .white,
                                                                duration:
                                                                    Duration(
                                                                        seconds:
                                                                            2),
                                                                isDismissible:
                                                                    true,
                                                                dismissDirection:
                                                                    DismissDirection
                                                                        .horizontal,
                                                                forwardAnimationCurve:
                                                                    Curves
                                                                        .easeOutBack,
                                                              );
                                                              couponApplied(
                                                                  true);
                                                            }
                                                          });
                                                        }
                                                      },
                                                      buttonColor:
                                                          AppColors.purple,
                                                    ),
                                                    Button("Cancel", onTap: () {
                                                      controller
                                                          .isCoupon(false);
                                                      couponController.clear();
                                                    },
                                                        buttonColor:
                                                            AppColors.smokeGray,
                                                        textColor:
                                                            AppColors.black),
                                                  ],
                                                )
                                            ],
                                          ),
                                        )
                                      : Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: Get.width * 0.02),
                                          child: Container(
                                            height: 60,
                                            decoration: BoxDecoration(
                                                color: AppColors.purple,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                    color: AppColors.purple)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            4.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                      .symmetric(
                                                                  horizontal:
                                                                      10),
                                                          child: Icon(
                                                            Icons
                                                                .check_circle_sharp,
                                                            color:
                                                                AppColors.green,
                                                          ),
                                                        ),
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              "You saved ₹ ${controller.cartData.value.discountCouponAmount} with this code 🎉",
                                                              style: inter.get14
                                                                  .w600.white,
                                                            ),
                                                            Text(
                                                              "Coupon Applied",
                                                              style: inter
                                                                  .get12
                                                                  .w600
                                                                  .windGrey,
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    controller.isCoupon(false);
                                                    couponApplied(false);
                                                    couponController.clear();
                                                    controller.getCartList(
                                                        coupon: couponController
                                                            .text);
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            6.0),
                                                    child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                color: AppColors
                                                                    .purple),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(4.0),
                                                          child: Icon(
                                                            Icons.close,
                                                            color:
                                                                AppColors.white,
                                                          ),
                                                        )),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                )
                              : InkWell(
                                  onTap: () {
                                    controller.isCoupon(true);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: Get.width * 0.06),
                                    child: _cartTile(
                                        leadingIcon: AssetsString.gift,
                                        title: "Apply Coupon",
                                        trailingIcon: AssetsString.right_arrow),
                                  ),
                                ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: Get.width * 0.06),
                          child: Column(
                            children: [
                              _cartTile(
                                  leadingIcon: AssetsString.cart,
                                  title: "Review Items",
                                  trailingWidget: SizedBox.shrink()),
                              ListView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: controller
                                      .cartData.value.orderItems?.length,
                                  itemBuilder: (context, i) {
                                    return _productList(
                                        i, couponController.text);
                                  })
                            ],
                          ),
                        ),
                      ],
                    ),
                    _divider(),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: Get.width * 0.06,
                          vertical: Get.height * 0.03),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: AppText(
                              "Subtotal",
                              style: inter.get16.w500.black,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                                right: Get.width * 0.03,
                                left: Get.width * 0.03,
                                top: Get.height * 0.03),
                            child: Column(
                              children: [
                                _priceTile(
                                    title: 'MRP Total',
                                    price:
                                        '₹ ${controller.cartData.value.mrpTotal}'),
                                _priceTile(
                                  title: 'Delivery Charges',
                                  price:
                                      '₹ ${controller.cartData.value.deliveryCost}',
                                  leadingColor: AppColors.purple,
                                  trailingColor: AppColors.purple,
                                ),
                                _priceTile(
                                    title: 'Discount',
                                    subText: controller.cartData.value
                                                .discountCouponAmount ==
                                            0
                                        ? ""
                                        : " (Coupon applied)",
                                    price: controller.cartData.value
                                                .discountCouponAmount ==
                                            0
                                        ? "₹ 0.0"
                                        : '₹ ${controller.cartData.value.discountCouponAmount}',
                                    sign: controller.cartData.value
                                                .discountCouponAmount ==
                                            0
                                        ? ""
                                        : "- ",
                                    trailingColor: AppColors.red),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  child: DefaultImage(
                                    AssetsString.dotted_line,
                                    width: Get.width,
                                  ),
                                ),
                                _priceTile(
                                    title: 'Subtotal',
                                    price:
                                        '₹ ${controller.cartData.value.payableAmount}',
                                    style: inter.get16.w600.black),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    _divider(),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: Get.width * 0.06),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _cartTile(
                              leadingIcon: AssetsString.alarm,
                              title: "Cancelation Policy",
                              trailingWidget: SizedBox.shrink()),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: Get.width * 0.03),
                            child: AppText(
                              remoteConfig.getString(
                                  FirebaseRemoteConfigKeys.cancellation_policy),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: inter.get14.w400.black,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.03),
                            child: Divider(
                              color: AppColors.lookGrey,
                              thickness: 1,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'Deliver to ',
                                  style: inter.w400.black,
                                  children: <TextSpan>[
                                    TextSpan(
                                        text: controller.addressType.value == ""
                                            ? ""
                                            : controller.addressType.value ==
                                                    "2"
                                                ? "WORK"
                                                : controller.addressType
                                                            .value ==
                                                        "1"
                                                    ? "HOME"
                                                    : "OTHER",
                                        style: inter.w600.black),
                                  ],
                                ),
                              ),
                              InkWell(
                                  onTap: () {
                                    Get.toNamed(Routes.MANAGE_ADDRESS);
                                  },
                                  child: _selectButton())
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.02),
                            child: AppText(
                              controller.address.value == ""
                                  ? "Please select the address"
                                  : controller.address.value,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: controller.address.value == ""
                                  ? inter.get13.w700.purple
                                  : inter.get13.w400.lightGrey,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                                top: Get.height * 0.02,
                                bottom: Get.height * 0.02),
                            child: Align(
                              alignment: Alignment.center,
                              child: AppButton(
                                "PAY",
                                onPressed: () async {
                                  if (controller.addressID.value != 0) {
                                    await UserRepo.getInstance()
                                        .createOrder(
                                            controller.addressID.value, coupon)
                                        .then((value) async {
                                      value.fold((l) {}, (r) async {
                                        controller.orderdata = r;
                                        controller.update();
                                        await UserRepo.getInstance()
                                            .cartCheckOut(
                                                controller.orderdata
                                                        ?.patymOrderUid ??
                                                    "",
                                                controller.orderdata
                                                        ?.payableAmount
                                                        .toString() ??
                                                    "")
                                            .then((value) {
                                          value.fold((l) {
                                            showSnackBar(
                                              "failed",
                                              "something want to wrong",
                                            );
                                          }, (r) async {
                                            try {
                                              await AllInOneSdk
                                                  .startTransaction(
                                                "TcNWbO81765014543279",
                                                controller.orderdata
                                                        ?.patymOrderUid ??
                                                    "",
                                                controller
                                                    .orderdata!.payableAmount
                                                    .toString(),
                                                r.body?.txnToken ?? "",
                                                "https://securegw-stage.paytm.in/theia/paytmCallback?ORDER_ID=${controller.orderdata?.patymOrderUid ?? ""}",
                                                true,
                                                true,
                                              ).then((value) async {
                                                if (value!["STATUS"] ==
                                                    'TXN_FAILURE') {
                                                  for (var i = 0;
                                                      i <
                                                          controller
                                                              .cartData
                                                              .value
                                                              .orderItems!
                                                              .length;
                                                      i++) {
                                                    Future.delayed(
                                                        Duration(
                                                            microseconds: 600),
                                                        () async {
                                                      await UserRepo
                                                              .getInstance()
                                                          .emptyCart(controller
                                                              .cartData
                                                              .value
                                                              .orderItems![i]
                                                              .id);
                                                    });
                                                  }
                                                  controller.isCart.value =
                                                      false;
                                                  controller.count.value = 0;
                                                  controller.update();
                                                  Get.to(SuccessScreen(
                                                    success: false,
                                                  ));
                                                } else if (value["STATUS"] ==
                                                    'PENDING') {
                                                  Get.to(SuccessScreen(
                                                    success: false,
                                                  ));
                                                } else if (value["STATUS"] ==
                                                    'TXN_SUCCESS') {
                                                  for (var i = 0;
                                                      i <
                                                          controller
                                                              .cartData
                                                              .value
                                                              .orderItems!
                                                              .length;
                                                      i++) {
                                                    Future.delayed(
                                                        Duration(
                                                            microseconds: 600),
                                                        () async {
                                                      await UserRepo
                                                              .getInstance()
                                                          .emptyCart(controller
                                                              .cartData
                                                              .value
                                                              .orderItems![i]
                                                              .id);
                                                    });
                                                  }
                                                  controller.isCart.value =
                                                      false;
                                                  controller.count.value = 0;
                                                  controller.update();
                                                  Get.offAll(SuccessScreen(
                                                    success: true,
                                                  ));
                                                } else {
                                                  for (var i = 0;
                                                      i <
                                                          controller
                                                              .cartData
                                                              .value
                                                              .orderItems!
                                                              .length;
                                                      i++) {
                                                    Future.delayed(
                                                        Duration(
                                                            microseconds: 600),
                                                        () async {
                                                      await UserRepo
                                                              .getInstance()
                                                          .emptyCart(controller
                                                              .cartData
                                                              .value
                                                              .orderItems![i]
                                                              .id);
                                                    });
                                                  }
                                                  controller.isCart.value =
                                                      false;
                                                  controller.count.value = 0;
                                                  controller.update();
                                                  Get.to(SuccessScreen(
                                                    success: false,
                                                  ));
                                                }

                                                print(value);
                                              });
                                            } on PlatformException catch (e) {
                                              appPrint(e);
                                              for (var i = 0;
                                                  i <
                                                      controller.cartData.value
                                                          .orderItems!.length;
                                                  i++) {
                                                Future.delayed(
                                                    Duration(microseconds: 600),
                                                    () async {
                                                  await UserRepo.getInstance()
                                                      .emptyCart(controller
                                                          .cartData
                                                          .value
                                                          .orderItems![i]
                                                          .id);
                                                });
                                              }
                                              controller.isCart.value = false;
                                              controller.count.value = 0;
                                              controller.update();
                                              Get.to(SuccessScreen(
                                                success: false,
                                              ));
                                            }
                                          });
                                          // mid
                                        });
                                      });
                                    });
                                  } else {
                                    Get.snackbar(
                                      "Address",
                                      "Please select address",
                                      snackPosition: SnackPosition.BOTTOM,
                                      backgroundColor: AppColors.purple,
                                      borderRadius: 20,
                                      margin: EdgeInsets.all(15),
                                      colorText: Colors.white,
                                      duration: Duration(seconds: 2),
                                      isDismissible: true,
                                      dismissDirection:
                                          DismissDirection.horizontal,
                                      forwardAnimationCurve: Curves.easeOutBack,
                                    );
                                  }
                                },
                                padding: EdgeInsets.symmetric(
                                    vertical: Get.height * 0.02,
                                    horizontal: Get.width * 0.35),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Center(
                child: CircularProgressIndicator(
                  color: Color(0xff691A47),
                ),
              );
            }
          })),
    );
  }

  Widget _selectButton() {
    return Container(
      height: 30,
      width: 80,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: AppColors.lightGrey)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Get.width * 0.01),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              "SELECT",
              style: inter.get13.w500.purple,
            ),
            DefaultImage(
              AssetsString.down_drop,
              width: 10,
              height: 6,
            ),
          ],
        ),
      ),
    );
  }

  Container _divider() {
    return Container(
      height: 15,
      width: Get.width,
      color: AppColors.deepWhite,
    );
  }

  Widget Button(
    String text, {
    required void Function() onTap,
    Color? textColor,
    Color? buttonColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
              color: buttonColor ?? AppColors.purple,
              borderRadius: BorderRadius.circular(5)),
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: Get.width * 0.03, vertical: Get.height * 0.01),
            child: Center(
                child: Text(
              text,
              style: inter.get14.w500.textColor(textColor ?? AppColors.white),
            )),
          ),
        ),
      ),
    );
  }

  Padding _productList(
    int i,
    String text,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.height * 0.023),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DefaultImage(
            controller.cartData.value.orderItems?[i].product?.productImg,
            borderRadius: BorderRadius.circular(10),
            height: 50,
            width: 50,
          ),
          SizedBox(
            width: 90,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  controller.cartData.value.orderItems?[i].product?.name ?? "",
                  maxLines: 2,
                  style: inter.get14.w400.black,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: Get.height * 0.005),
                  child: AppText(
                    "${controller.cartData.value.orderItems?[i].product?.weight ?? ""} ${controller.cartData.value.orderItems![i].product?.weightUnitName ?? ""}",
                    maxLines: 1,
                    style: inter.get13.w400.lightGrey,
                  ),
                )
              ],
            ),
          ),
          _updateButton(controller.cartData.value.orderItems![i].quantity, i,
              onMin: () {
            if (controller.productCount[i] <= 1) {
              controller.isAdded[i] = false;
              controller
                  .deleteCartItem(
                      controller.cartData.value.orderItems![i].id.toString())
                  .then((value) async =>
                      await UserRepo.getInstance().cartList().then((value) {
                        value.fold((l) {
                          controller.isCart(false);
                          Get.back();
                        }, (r) {});
                      }));
            } else {
              controller.productCount[i] = controller.productCount[i] - 1;
              controller
                  .updateCartItem(
                      controller.cartData.value.orderItems![i].id.toString(),
                      productId: controller
                          .cartData.value.orderItems![i].product?.id
                          .toString(),
                      quantity: controller.productCount[i].toString())
                  .then((value) =>
                      controller.getCartList(coupon: text).then((value) {
                        controller.getCartList(coupon: text);
                      }));
            }
            controller.update();
          }, onPlus: () {
            controller.productCount[i] = controller.productCount[i] + 1;

            controller
                .updateCartItem(
                    controller.cartData.value.orderItems![i].id.toString(),
                    productId: controller
                        .cartData.value.orderItems![i].product?.id
                        .toString(),
                    quantity: controller.productCount[i].toString())
                .then((value) => controller
                    .getCartList(coupon: text)
                    .then((value) => controller.getCartList()));
            controller.update();
          }),
          AppText(
            "₹${controller.cartData.value.orderItems![i].orderAmount ?? ""}",
            style: inter.get16.w500.black,
          ),
        ],
      ),
    );
  }

  Widget _updateButton(
    int productCount,
    int i, {
    required void Function() onMin,
    required void Function() onPlus,
  }) {
    return Container(
      height: 30,
      width: 82,
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.02),
      decoration: BoxDecoration(
          color: AppColors.purple, borderRadius: BorderRadius.circular(5)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
              onTap: onMin,
              child: Icon(Icons.remove, color: AppColors.white, size: 20)),
          AppText(
            productCount.toString(),
            style: inter.get13.w500.white,
          ),
          InkWell(
              onTap: onPlus,
              child: Icon(Icons.add, color: AppColors.white, size: 20))
        ],
      ),
    );
  }

  Widget _cartTile(
      {required String leadingIcon,
      required String title,
      String? trailingIcon,
      Widget? trailingWidget}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.height * 0.023),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              DefaultImage(
                leadingIcon,
                height: 20,
                width: 20,
                color: AppColors.black,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: Get.width * 0.04),
                child: AppText(
                  title,
                  style: inter.get16.black.w500,
                ),
              )
            ],
          ),
          trailingWidget ??
              DefaultImage(
                trailingIcon,
                height: 12,
                width: 12,
                color: AppColors.black,
              ),
        ],
      ),
    );
  }

  Widget _priceTile(
      {required String title,
      required String price,
      String? subText,
      Color? leadingColor,
      Color? trailingColor,
      String? sign,
      TextStyle? style}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.height * 0.005),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              AppText(
                title,
                style: style ??
                    inter.get14.w400.textColor(leadingColor ?? AppColors.black),
              ),
              if (subText != null)
                AppText(
                  subText,
                  style: inter.get12.w400.lightGrey,
                ),
            ],
          ),
          Row(
            children: [
              if (sign != null)
                AppText(
                  sign,
                  style: inter.get14.w400
                      .textColor(trailingColor ?? AppColors.black),
                ),
              SizedBox(
                width: 80,
                child: AppText(
                  price,
                  style: style ??
                      inter.get14.w400
                          .textColor(trailingColor ?? AppColors.black),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Future<void> _showDialog(context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(5.0), // Set the border radius here
          ),
          backgroundColor: AppColors.white,
          content: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              'Do you want to exit your cart?',
              style: inter.bold.purple.get16,
            ),
          ),
          actions: [
            TextButton(
              child: Text(
                'Yes',
                style: inter.bold.purple.get14,
              ),
              onPressed: () {
                Get.back();
                Get.back();
              },
            ),
            TextButton(
              child: Text(
                'No',
                style: inter.bold.lightGrey.get14,
              ),
              onPressed: () {
                Get.back();
              },
            ),
          ],
        );
      },
    );
  }
}
