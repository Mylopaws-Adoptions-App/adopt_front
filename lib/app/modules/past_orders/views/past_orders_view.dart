import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/reusable/app_button/app_button.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../Pages/MainScreen/MainScreen.dart';
import '../../../app_theme/colors.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_field/searchField.dart';
import '../../../reusable/generated_scaffold.dart';
import '../../../reusable/global_widget.dart';
import '../../../routes/app_pages.dart';
import '../controllers/past_orders_controller.dart';

class PastOrdersView extends GetView<PastOrdersController> {
  PastOrdersView({Key? key}) : super(key: key);

  PastOrdersController controller = Get.find<PastOrdersController>();

  @override
  Widget build(BuildContext context) {
    return appScaffold(
        backgroundColor: AppColors.white,
        appBar: LopawsAppBar(
          leadingTap: () {
            Get.offAll(TestScreen(
              type: true,
              pageIndex: 3,
            ));
          },
          appBarType: BarType.normal,
          centerTitle: true,
          titleText: "Past Orders",
        ),
        body: SmartRefresher(
          enablePullDown: true,
          controller: controller.pastOrderRefreshController,
          header: refreshIndicator(),
          onRefresh: () async {
            controller.fetchPastOrders();
            controller.pastOrderRefreshController.refreshCompleted();
          },
          child:
              GetBuilder(builder: (PastOrdersController pastOrdersController) {
            return Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: Get.height * 0.04,
                          horizontal: Get.width * 0.06),
                      child: SearchField(
                          onChanged: (value) {
                            controller.searchedOrderList.clear();
                            for (var i = 0;
                                i < pastOrdersController.orderList.length;
                                i++) {
                              if (pastOrdersController.orderList[i].orderId
                                  .toLowerCase()
                                  .contains(value.toLowerCase())) {
                                controller.searchedOrderList
                                    .add(pastOrdersController.orderList[i]);
                              }
                            }
                            controller.update();
                          },
                          controller: controller.searchController,
                          lableText: "Search for Past Orders"),
                    ),
                    ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount:
                            pastOrdersController.searchedOrderList.isEmpty
                                ? pastOrdersController.orderList.length
                                : pastOrdersController.searchedOrderList.length,
                        itemBuilder: (context, index) {
                          if (pastOrdersController.searchedOrderList.isEmpty) {
                            return InkWell(
                              onTap: () {
                                Get.toNamed(Routes.TRACK_ORDER, arguments: [
                                  pastOrdersController.orderList[index].orderId,
                                  pastOrdersController
                                      .orderList[index].orderStatus,
                                  (pastOrdersController
                                              .orderList[index].orderStatus
                                              .toLowerCase() ==
                                          "cancelled".toLowerCase()
                                      ? true
                                      : pastOrdersController
                                                  .orderList[index].orderStatus
                                                  .toLowerCase() ==
                                              "return_in_progress".toLowerCase()
                                          ? true
                                          : pastOrdersController
                                                      .orderList[index]
                                                      .orderStatus
                                                      .toLowerCase() ==
                                                  "return_completed"
                                                      .toLowerCase()
                                              ? true
                                              : pastOrdersController
                                                          .orderList[index]
                                                          .orderStatus
                                                          .toLowerCase() ==
                                                      "refunded".toLowerCase()
                                                  ? true
                                                  : false),
                                ]);
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: Get.height * 0.015,
                                    horizontal: Get.width * 0.04),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.25),
                                        spreadRadius: 2,
                                        blurRadius: 5,
                                        offset: Offset(
                                            0, 3), // changes position of shadow
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(Get.height * 0.02),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                AppText(
                                                  "Order Id - ${pastOrdersController.orderList[index].orderId}",
                                                  style: inter.get16.w600,
                                                ),
                                                AppText(
                                                  DateFormat('d MMM, hh:mm a')
                                                      .format(
                                                          pastOrdersController
                                                              .orderList[index]
                                                              .orderedDate),
                                                  style: inter
                                                      .get12.w400.lightGrey,
                                                )
                                              ],
                                            ),
                                            AppButton(
                                              "Track Order",
                                              onPressed: () {
                                                Get.toNamed(Routes.TRACK_ORDER,
                                                    arguments: [
                                                      pastOrdersController
                                                          .orderList[index]
                                                          .orderId,
                                                      pastOrdersController
                                                          .orderList[index]
                                                          .orderStatus,
                                                      (pastOrdersController
                                                                  .orderList[
                                                                      index]
                                                                  .orderStatus
                                                                  .toLowerCase() ==
                                                              "cancelled"
                                                                  .toLowerCase()
                                                          ? true
                                                          : pastOrdersController
                                                                      .orderList[
                                                                          index]
                                                                      .orderStatus
                                                                      .toLowerCase() ==
                                                                  "return_in_progress"
                                                                      .toLowerCase()
                                                              ? true
                                                              : pastOrdersController
                                                                          .orderList[
                                                                              index]
                                                                          .orderStatus
                                                                          .toLowerCase() ==
                                                                      "return_completed"
                                                                          .toLowerCase()
                                                                  ? true
                                                                  : pastOrdersController
                                                                              .orderList[index]
                                                                              .orderStatus
                                                                              .toLowerCase() ==
                                                                          "refunded".toLowerCase()
                                                                      ? true
                                                                      : false),
                                                    ]);
                                              },
                                              textStyle: inter.get12.w400.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                  vertical: Get.height * 0.008,
                                                  horizontal:
                                                      Get.width * 0.025),
                                            )
                                          ],
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: Get.height * 0.01),
                                          child: Divider(
                                            color: AppColors.lookGrey,
                                            thickness: 1,
                                          ),
                                        ),
                                        ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          itemCount: pastOrdersController
                                              .orderList[index]
                                              .orderDetails
                                              .length,
                                          itemBuilder: (context, i) {
                                            return AppText(
                                              "${pastOrdersController.orderList[index].orderDetails[i].product.quantity} x ${pastOrdersController.orderList[index].orderDetails[i].product.name}",
                                              style: inter.get12.black,
                                            );
                                          },
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: Get.height * 0.01),
                                          child: Divider(
                                            color: AppColors.lookGrey,
                                            thickness: 1,
                                          ),
                                        ),
                                        _statusTile(
                                          onPress: () {
                                            pastOrdersController.cancelOrder(
                                                pastOrdersController
                                                    .orderList[index].orderId);
                                          },
                                          title: pastOrdersController
                                                      .orderList[index]
                                                      .orderStatus
                                                      .toLowerCase() ==
                                                  "cancelled".toLowerCase()
                                              ? ""
                                              : pastOrdersController
                                                          .orderList[index]
                                                          .orderStatus
                                                          .toLowerCase() ==
                                                      "return_in_progress"
                                                          .toLowerCase()
                                                  ? ""
                                                  : pastOrdersController
                                                              .orderList[index]
                                                              .orderStatus
                                                              .toLowerCase() ==
                                                          "return_completed"
                                                              .toLowerCase()
                                                      ? ""
                                                      : pastOrdersController
                                                                  .orderList[
                                                                      index]
                                                                  .orderStatus
                                                                  .toLowerCase() ==
                                                              "refunded"
                                                                  .toLowerCase()
                                                          ? ""
                                                          : "Cancel Order",
                                          price:
                                              '₹ ${pastOrdersController.orderList[index].mrpTotal}',
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return InkWell(
                              onTap: () {
                                Get.toNamed(Routes.TRACK_ORDER, arguments: [
                                  pastOrdersController
                                      .searchedOrderList[index].orderId,
                                  pastOrdersController
                                      .searchedOrderList[index].orderStatus,
                                  pastOrdersController.searchedOrderList[index]
                                              .orderStatus
                                              .toLowerCase() ==
                                          "cancelled".toLowerCase()
                                      ? true
                                      : pastOrdersController
                                                  .searchedOrderList[index]
                                                  .orderStatus
                                                  .toLowerCase() ==
                                              "return_in_progress".toLowerCase()
                                          ? true
                                          : pastOrdersController
                                                      .searchedOrderList[index]
                                                      .orderStatus
                                                      .toLowerCase() ==
                                                  "return_completed"
                                                      .toLowerCase()
                                              ? true
                                              : pastOrdersController
                                                          .searchedOrderList[
                                                              index]
                                                          .orderStatus
                                                          .toLowerCase() ==
                                                      "refunded".toLowerCase()
                                                  ? true
                                                  : false,
                                ]);
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: Get.height * 0.015,
                                    horizontal: Get.width * 0.04),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.25),
                                        spreadRadius: 2,
                                        blurRadius: 5,
                                        offset: Offset(
                                            0, 3), // changes position of shadow
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(Get.height * 0.02),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                AppText(
                                                  "Order Id - ${pastOrdersController.searchedOrderList[index].orderId}",
                                                  style: inter.get16.w600,
                                                ),
                                                AppText(
                                                  DateFormat('d MMM, hh:mm a')
                                                      .format(
                                                          pastOrdersController
                                                              .searchedOrderList[
                                                                  index]
                                                              .orderedDate),
                                                  style: inter
                                                      .get12.w400.lightGrey,
                                                )
                                              ],
                                            ),
                                            AppButton(
                                              "Track Order",
                                              onPressed: () {
                                                Get.toNamed(Routes.TRACK_ORDER,
                                                    arguments: [
                                                      pastOrdersController
                                                          .searchedOrderList[
                                                              index]
                                                          .orderId,
                                                      pastOrdersController
                                                          .searchedOrderList[
                                                              index]
                                                          .orderStatus,
                                                      pastOrdersController
                                                                  .searchedOrderList[
                                                                      index]
                                                                  .orderStatus
                                                                  .toLowerCase() ==
                                                              "cancelled"
                                                                  .toLowerCase()
                                                          ? true
                                                          : pastOrdersController
                                                                      .searchedOrderList[
                                                                          index]
                                                                      .orderStatus
                                                                      .toLowerCase() ==
                                                                  "return_in_progress"
                                                                      .toLowerCase()
                                                              ? true
                                                              : pastOrdersController
                                                                          .searchedOrderList[
                                                                              index]
                                                                          .orderStatus
                                                                          .toLowerCase() ==
                                                                      "return_completed"
                                                                          .toLowerCase()
                                                                  ? true
                                                                  : pastOrdersController
                                                                              .searchedOrderList[index]
                                                                              .orderStatus
                                                                              .toLowerCase() ==
                                                                          "refunded".toLowerCase()
                                                                      ? true
                                                                      : false,
                                                    ]);
                                              },
                                              textStyle: inter.get12.w400.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                  vertical: Get.height * 0.008,
                                                  horizontal:
                                                      Get.width * 0.025),
                                            )
                                          ],
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: Get.height * 0.01),
                                          child: Divider(
                                            color: AppColors.lookGrey,
                                            thickness: 1,
                                          ),
                                        ),
                                        ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          itemCount: pastOrdersController
                                              .searchedOrderList[index]
                                              .orderDetails
                                              .length,
                                          itemBuilder: (context, i) {
                                            return AppText(
                                              "${pastOrdersController.searchedOrderList[index].orderDetails[i].product.quantity} x ${pastOrdersController.searchedOrderList[index].orderDetails[i].product.name}",
                                              style: inter.get12.black,
                                            );
                                          },
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: Get.height * 0.01),
                                          child: Divider(
                                            color: AppColors.lookGrey,
                                            thickness: 1,
                                          ),
                                        ),
                                        _statusTile(
                                          onPress: (){
                                            pastOrdersController.cancelOrder(
                                                pastOrdersController
                                                    .searchedOrderList[index].orderId);
                                          },
                                          title: pastOrdersController
                                                      .searchedOrderList[index]
                                                      .orderStatus
                                                      .toLowerCase() ==
                                                  "cancelled".toLowerCase()
                                              ? ""
                                              : pastOrdersController
                                                          .searchedOrderList[
                                                              index]
                                                          .orderStatus
                                                          .toLowerCase() ==
                                                      "return_in_progress"
                                                          .toLowerCase()
                                                  ? ""
                                                  : pastOrdersController
                                                              .searchedOrderList[
                                                                  index]
                                                              .orderStatus
                                                              .toLowerCase() ==
                                                          "return_completed"
                                                              .toLowerCase()
                                                      ? ""
                                                      : pastOrdersController
                                                                  .searchedOrderList[
                                                                      index]
                                                                  .orderStatus
                                                                  .toLowerCase() ==
                                                              "refunded"
                                                                  .toLowerCase()
                                                          ? ""
                                                          : "Cancel Order",
                                          price:
                                              '₹ ${pastOrdersController.searchedOrderList[index].mrpTotal}',
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }
                        })
                  ],
                ),
              ),
            );
          }),
        ));
  }

  Widget _statusTile({
    required String title,
    required String price,
    required void Function() onPress,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.height * 0.005),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: onPress,
            child: Container(
              height: 35,
              width: Get.width / 3.5,
              child: Center(
                child: AppText(
                  title,
                  style: inter.get14.w600.red,
                ),
              ),
            ),
          ),
          AppText(
            price,
            style: inter.get14.w600.black,
          )
        ],
      ),
    );
  }
}
