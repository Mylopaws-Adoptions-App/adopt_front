import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/cart_view.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../core/api_service/repo/user_repo.dart';
import '../../../core/models/local/argument_model.dart';
import '../../../core/models/server_response/add_to_cart.dart';
import '../../../core/models/server_response/adds_list.dart';
import '../../../core/models/server_response/create_order.dart';
import '../../../core/models/server_response/productList.dart' as product;
import '../../../core/models/server_response/productList.dart';
import '../../../core/models/server_response/product_details.dart';
import '../../../utils/remote_config.dart';
import '../../../utils/utils.dart';
import '../../market_place_home/controllers/market_place_home_controller.dart';
import '../views/filter_view.dart';

class SubCategoryController extends GetxController {
  var isBanner = false.obs;
  var isCart = false.obs;
  var isProduct = false.obs;
  var isSearchBar = false.obs;
  final selectedInt = 0.obs;
  String? subCartId;
  RxList<int> productCount = <int>[].obs;
  var cartData = CartData().obs;
  final count = 0.obs;
  final isCoupon = false.obs;
  var address = "".obs;
  var addressType = "".obs;
  var result = "".obs;
  RxInt addressID = 0.obs;
  CreateOrder? _orderdata;
  var paymentResponse = "".obs;
  var catSelected = false.obs;

  CreateOrder? get orderdata => _orderdata;

  set orderdata(CreateOrder? value) {
    _orderdata = value;
    update();
  }

  final remoteConfig = FirebaseRemoteConfigService();
  final selectedItem = [].obs;
  RxList<bool> isAdded = <bool>[].obs;
  final RxList<int> quantity = <int>[].obs;
  RxList<int> cartId = <int>[].obs;
  RxList<int> cartIdForDelete = <int>[].obs;
  final formKey = GlobalKey<FormState>();
  final sliderIndex = 0.obs;
  final innerSliderIndex = 0.obs;
  var isLoading = false.obs;
  var allChips = List<ChipData>.empty(growable: true).obs;

  RefreshController cartRefreshController =
      RefreshController(initialRefresh: false);
  ProductDetails productDetails = ProductDetails();
  var selectedValue = 0.obs;
  AddsList addsList = AddsList();
  ProductList productList = ProductList();
  RxList<product.Result> productResult = <product.Result>[].obs;
  AddToCart cartResponse = AddToCart();
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final MarketPlaceHomeController marketData =
      Get.find<MarketPlaceHomeController>();
  double min = 100.0;
  double max = 10000.0;
  final textStreamController = StreamController<String>();
  var currentRange;

  var filterData = Get.arguments[1][Get.arguments[0]].id;
  RefreshController refreshController =
      RefreshController(initialRefresh: false);

  List<ListedItem> filterOptions = [
    ListedItem(title: "Top Deal", isSelected: false, quantity: '105'),
    ListedItem(title: "Dinner", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
    ListedItem(title: "Munchies", isSelected: false, quantity: '105'),
  ];

  void deleteChip(String id) {
    allChips.removeWhere((element) => element.id == id);
  }

  @override
  void onInit() {
    super.onInit();
    getData();
    max = remoteConfig.getDouble(FirebaseRemoteConfigKeys.price_max);
    min = remoteConfig.getDouble(FirebaseRemoteConfigKeys.price_min);
    currentRange = SfRangeValues(min, max).obs;
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  Future<void> onClose() async {
    if (cartIdForDelete.isNotEmpty) {
      for (int i = 0; i < cartIdForDelete.length; i++) {
        await UserRepo.getInstance().emptyCart(cartIdForDelete[i]);
      }
    }

    super.onClose();
  }

  getData() {
    getCartList()
        .then((value) => getAddsList().then(
            (value) => getProductList(Get.arguments[1][Get.arguments[0]].id)))
        .then((value) async {
      var item = marketData.categoryList.results!
          .where((element) => element.parent != null)
          .toList();
      selectedItem.value = item
          .where((element) =>
              element.parent == Get.arguments[1][Get.arguments[0]].id)
          .toList();
      update();
      await UserRepo.getInstance()
          .getProductList(id: Get.arguments[1][Get.arguments[0]].id)
          .then((value) {
        productList = value!;
        productResult.value = productList.results!;
      });
      for (int i = 0; i < selectedItem.length; i++) {
        await UserRepo.getInstance()
            .getProductList(id: selectedItem[i].id)
            .then((response) {
          productList = response!;
          productResult.addAll(productList.results
                  ?.where((element) => element.categoryName != null)
                  .toList() ??
              []);
        });
      }
    });
  }

  Future<void> reloadData() async {
    getData();
    refreshController.refreshCompleted();
  }

  Future<void> refreshCartData() async {
    getCartList();
    cartRefreshController.refreshCompleted();
  }

  Future<void> getAddsList() async {
    try {
      isBanner(false);
      await UserRepo.getInstance().getAddsList().then((response) {
        addsList = response!;

        isBanner(true);
      }, onError: (error) {
        isBanner(false);
        errorSnack(error);
      });
    } catch (e) {
      isBanner(false);
      errorSnack(e.toString());
    }
  }

  void filterList(String searchQuery) {
    productResult.value = productList.results
            ?.where((element) => element.categoryName != null)
            .toList() ??
        [];
    if (searchQuery.isNotEmpty) {
      var data = productResult.retainWhere((result) => result.categoryName!
          .toLowerCase()
          .contains(searchQuery.toLowerCase()));
      print(productResult.length);
      print("data");
    } else {
      productResult.clear();
      productResult.value = productList.results
              ?.where((element) => element.categoryName != null)
              .toList() ??
          [];
    }
  }

  void priceRange(double? min, double? max) {
    productResult.value = productList.results
            ?.where((element) => element.price != null)
            .toList() ??
        [];
    if (min != null && max != null) {
      var data = productResult.retainWhere((result) =>
          double.parse(result.price!) >= min &&
          double.parse(result.price!) <= max);
      print(productResult.length);
      print("data");
    } else {
      productResult.clear();
      productResult.value = productList.results
              ?.where((element) => element.price != null)
              .toList() ??
          [];
    }
  }

  Future<void> getProductList(int id) async {
    try {
      isProduct(false);
      await UserRepo.getInstance().getProductList(id: id).then((response) {
        productList = response!;
        productResult.value = productList.results
                ?.where((element) => element.categoryName != null)
                .toList() ??
            [];
        isProduct(true);
      }, onError: (error) {
        isProduct(false);
        errorSnack(error);
      });
    } catch (e) {
      isProduct(false);
      errorSnack(e.toString());
    }
  }

  Future<void> addToCart(int id, int quantity) async {
    try {
      await UserRepo.getInstance().addToCart(id, quantity).then((response) {
        response.fold((l) {
          errorSnack(l.error.toString());
        }, (r) {
          cartResponse = r!;
          return AddToCart;
        });
      }, onError: (error) {
        errorSnack(error);
      });
    } catch (e) {
      errorSnack(e.toString());
    }
  }

  Future<CartData> getCartList({String? coupon}) async {
    try {
      await UserRepo.getInstance().cartList(coupon: coupon).then((response) {
        response.fold((l) {
          isCart(false);
        }, (r) {
          cartData.value = r;

          for (int i = 0; i < r.orderItems!.length; i++) {
            if (!cartIdForDelete.contains(r.orderItems![i].id)) {
              cartIdForDelete.add(r.orderItems?[i].id);
              cartId.add(r.orderItems?[i].id);
            }
          }

          isCart(true);
          return cartData.value;
        });
      }, onError: (error) {
        isCart(false);
        errorSnack(error);
      });
    } catch (e) {
      isCart(false);
      errorSnack(e.toString());
    }
    return cartData.value;
  }

  Future<void> clearCart() async {
    try {
      await UserRepo.getInstance().cartList();
    } catch (e) {
      errorSnack(e.toString());
    }
  }

  Future<void> updateCartItem(String cartId,
      {String? productId, String? quantity}) async {
    try {
      await UserRepo.getInstance()
          .updateCartItem(cartId, productId: productId, quantity: quantity);
    } catch (e) {
      errorSnack(e.toString());
    }
  }

  Future<void> deleteCartItem(
    String cartId,
  ) async {
    try {
      await UserRepo.getInstance().deleteCartItem(cartId);
    } catch (e) {
      errorSnack(e.toString());
    }
  }
}
