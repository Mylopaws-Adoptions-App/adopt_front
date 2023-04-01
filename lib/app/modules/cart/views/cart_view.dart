import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/assets.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';

import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_button/app_button.dart';
import '../../../reusable/global_widget.dart';
import '../controllers/cart_controller.dart';

class CartView extends GetView<CartController> {
  const CartView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          centerTitle: true,
          titleText: "Cart",
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: Get.height * 0.02),
          child: ListView(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: Get.width * 0.06),
                child: Column(
                  children: [
                    _cartTile(
                        leadingIcon: AssetsString.gift,
                        title: "Apply Coupon",
                        trailingIcon: AssetsString.right_arrow),
                    _cartTile(
                        leadingIcon: AssetsString.cart,
                        title: "Review Items",
                        trailingWidget: SizedBox.shrink()),
                    _productList(),
                  ],
                ),
              ),
              _divider(),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: Get.width * 0.06, vertical: Get.height * 0.03),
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
                          _priceTile(title: 'MRP Total', price: '₹ 100'),
                          _priceTile(
                            title: 'Delivery Charges',
                            price: '₹ 15',
                            leadingColor: AppColors.purple,
                            trailingColor: AppColors.purple,
                          ),
                          _priceTile(
                              title: 'Discount',
                              subText: " (Coupon applied)",
                              price: '₹ 15',
                              sign: "- ",
                              trailingColor: AppColors.red),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: DefaultImage(
                              AssetsString.dotted_line,
                              width: Get.width,
                            ),
                          ),
                          _priceTile(
                              title: 'Subtotal',
                              price: '₹ 100',
                              style: inter.get16.w600.black),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              _divider(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: Get.width * 0.06),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _cartTile(
                        leadingIcon: AssetsString.alarm,
                        title: "Cancelation Policy",
                        trailingWidget: SizedBox.shrink()),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: Get.width * 0.03),
                      child: AppText(
                        "Orders cannot be cancelled and are non-refundable once packed for delivery",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: inter.get14.w400.black,
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: Get.height * 0.03),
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
                              TextSpan(text: 'WORK', style: inter.w600.black),
                            ],
                          ),
                        ),
                        Container(
                          height: 30,
                          width: 80,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: AppColors.lightGrey)),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: Get.width * 0.01),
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
                        )
                      ],
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: Get.height * 0.02),
                      child: AppText(
                        "7th Floor, Delta Block, Embassy Tech Square, ...",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: inter.get13.w400.lightGrey,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          top: Get.height * 0.02, bottom: Get.height * 0.02),
                      child: Align(
                        alignment: Alignment.center,
                        child: AppButton(
                          "PAY",
                          onPressed: () {},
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
        ));
  }

  Container _divider() {
    return Container(
      height: 15,
      width: Get.width,
      color: AppColors.deepWhite,
    );
  }

  Padding _productList() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.height * 0.023),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DefaultImage(
            "https://images.unsplash.com/photo-1604497181015-76590d828b75?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1171&q=80",
            height: 50,
            width: 50,
          ),
          SizedBox(
            width: 90,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  "Fresh Kisses Dog chews",
                  maxLines: 2,
                  style: inter.get14.w400.black,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: Get.height * 0.005),
                  child: AppText(
                    "200 gm",
                    maxLines: 1,
                    style: inter.get13.w400.lightGrey,
                  ),
                )
              ],
            ),
          ),
          Container(
            height: 30,
            width: 82,
            padding: EdgeInsets.symmetric(horizontal: Get.width * 0.02),
            decoration: BoxDecoration(
                color: AppColors.purple,
                borderRadius: BorderRadius.circular(5)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DefaultImage(
                  AssetsString.min,
                  height: 2,
                  width: 2,
                ),
                AppText(
                  "1",
                  style: inter.get13.w500.white,
                ),
                DefaultImage(
                  AssetsString.plus,
                  height: 14,
                  width: 14,
                ),
              ],
            ),
          ),
          AppText(
            "₹100",
            style: inter.get16.w500.black,
          ),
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
                width: 60,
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
}
