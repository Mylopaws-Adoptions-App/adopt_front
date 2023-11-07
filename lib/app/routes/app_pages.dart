import 'package:get/get.dart';

import '../../app/modules/product_details/bindings/product_details_binding.dart';
import '../../app/modules/product_details/views/product_details_view.dart';
import '../modules/aboutus/bindings/aboutus_binding.dart';
import '../modules/aboutus/views/aboutus_view.dart';
import '../modules/cart/bindings/cart_binding.dart';
import '../modules/cart/views/cart_view.dart';
import '../modules/coupons/bindings/coupons_binding.dart';
import '../modules/coupons/views/coupons_view.dart';
import '../modules/manage_address/bindings/manage_address_binding.dart';
import '../modules/manage_address/views/manage_address_view.dart';
import '../modules/market_place_home/bindings/market_place_home_binding.dart';
import '../modules/market_place_home/views/market_place_home_view.dart';
import '../modules/no_address/bindings/no_address_binding.dart';
import '../modules/no_address/views/no_address_view.dart';
import '../modules/past_orders/bindings/past_orders_binding.dart';
import '../modules/past_orders/views/past_orders_view.dart';
import '../modules/sub_category/bindings/sub_category_binding.dart';
import '../modules/sub_category/views/sub_category.dart';
import '../modules/trackOrder/bindings/track_order_binding.dart';
import '../modules/trackOrder/views/track_order_view.dart';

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
      page: () => SubCategory(),
      binding: PetFoodListBinding(),
    ),
    GetPage(
      name: _Paths.CART,
      page: () => const CartView(),
      binding: CartBinding(),
      transition: Transition.downToUp,
      transitionDuration: Duration(milliseconds: 200),
    ),
    GetPage(
      name: _Paths.PAST_ORDERS,
      page: () => PastOrdersView(),
      binding: PastOrdersBinding(),
    ),
    GetPage(
      name: _Paths.MANAGE_ADDRESS,
      page: () => const ManageAddressView(),
      binding: ManageAddressBinding(),
    ),
    GetPage(
      name: _Paths.COUPONS,
      page: () => const CouponsView(),
      binding: CouponsBinding(),
    ),
    GetPage(
      name: _Paths.NO_ADDRESS,
      page: () => const NoAddressView(),
      binding: NoAddressBinding(),
    ),
    GetPage(
      name: _Paths.TRACK_ORDER,
      page: () => TrackOrderView(),
      binding: TrackOrderBinding(),
    ),
    GetPage(
      name: _Paths.ABOUTUS,
      page: () => const AboutusView(),
      binding: AboutusBinding(),
    ),
  ];
}
