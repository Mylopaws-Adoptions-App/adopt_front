import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/core/models/past_order.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../core/api_service/repo/user_repo.dart';

class PastOrdersController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  List<Orders> orderList = [];
  List<Orders> searchedOrderList = [];
  RefreshController pastOrderRefreshController =
      RefreshController(initialRefresh: false);

  @override
  void onInit() {
    fetchPastOrders();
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

  fetchPastOrders() async {
    await UserRepo.getInstance().pastOrder().then((value) {
      value.fold((l) {}, (r) {
        orderList = r.results;
        update();
      });
    });
  }

  cancelOrder(String id) async {
    await UserRepo.getInstance().cancelOrder(id).then((value) {
      pastOrderRefreshController.requestRefresh();
    });
  }
}
