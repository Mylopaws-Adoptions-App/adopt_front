import 'package:get/get.dart';

import '../../app/modules/product_details/bindings/product_details_binding.dart';
import '../../app/modules/product_details/views/product_details_view.dart';
import '../modules/cart/bindings/cart_binding.dart';
import '../modules/cart/views/cart_view.dart';
import '../modules/market_place_home/bindings/market_place_home_binding.dart';
import '../modules/market_place_home/views/market_place_home_view.dart';
import '../modules/sub_category/bindings/sub_category_binding.dart';
import '../modules/sub_category/views/sub_category.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.MARKET_PLACE_HOME;

  static final routes = [
    GetPage(
      name: _Paths.MARKET_PLACE_HOME,
      page: () => MarketPlaceHomeView(),
      binding: MarketPlaceHomeBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_DETAILS,
      page: () => ProductDetailsView(),
      binding: ProductDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PET_FOOD_LIST,
      page: () => const SubCategory(),
      binding: PetFoodListBinding(),
    ),
    GetPage(
      name: _Paths.CART,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
  ];
}
