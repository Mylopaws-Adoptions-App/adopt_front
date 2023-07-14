import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/core/api_service/repo/user_repo.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../core/api_service/network/app_dio.dart';
import '../../../core/models/server_response/category_list.dart';
import '../../../utils/connection.dart';
import '../../../utils/utils.dart';

class MarketPlaceHomeController extends GetxController {
  var isDataLoading = true.obs;
  var searchedData = "".obs;
  RxList<Result> itemList = <Result>[].obs;
  CategoryList categoryList = CategoryList();
  final TextEditingController searchController = TextEditingController();
  final List<StreamSubscription> _streams = [];
  RefreshController refreshController =
  RefreshController(initialRefresh: false);


  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver;
    _internetAvailability();
    getCategoryList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    WidgetsBinding.instance.removeObserver;
    super.dispose();
  }


  Future<void> reloadData() async {
    getCategoryList();
    refreshController.refreshCompleted();
  }



  void filterList(String searchQuery) {
    itemList.value = categoryList.results?.where((element) => element.parent == null).toList() ?? [];
    if (searchQuery.isNotEmpty) {
      itemList.retainWhere((item) =>
          item.name!.toLowerCase().contains(searchQuery.toLowerCase()) ||
          item.name!.toLowerCase().contains(searchQuery.toLowerCase()));
    } else {
      itemList.clear();
      itemList.value = categoryList.results?.where((element) => element.parent == null).toList() ?? [];
    }
  }

  Future<void> getCategoryList() async {
    try {
      isDataLoading(true);
      await UserRepo.getInstance().getCategoryList().then((response) {
        categoryList = response!;
        itemList.value = categoryList.results?.where((element) => element.parent == null).toList() ?? [];
        isDataLoading(false);
      }, onError: (error) {
        isDataLoading(false);
        errorSnack(error);
      });
    } catch (e) {
      isDataLoading(false);
      errorSnack(e.toString());
    }
  }

  _internetAvailability() async {
    _streams.add(Connectivity().onConnectivityChanged.listen((event) => _checkInternetStatus(event)));
    if (GetPlatform.isIOS) {
      _checkInternetStatus(await Connectivity().checkConnectivity());
    }
  }

  _checkInternetStatus(ConnectivityResult result) async {
    if (result == ConnectivityResult.none) {
      isInternetAvailable = false;
    } else {
      isInternetAvailable = await DataConnectionChecker().hasConnection;
    }
  }
}
