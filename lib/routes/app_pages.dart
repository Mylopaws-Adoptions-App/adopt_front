import 'package:get/get.dart';

import '../marketplace/app/modules/MarketPlaceHome/bindings/market_place_home_binding.dart';
import '../marketplace/app/modules/MarketPlaceHome/views/fosters_details_screen.dart';
import '../marketplace/app/modules/MarketPlaceHome/views/market_place_home_view.dart';
import '../marketplace/app/modules/MarketPlaceHome/views/pet_food_details.dart';
import '../marketplace/app/modules/MarketPlaceHome/views/product_details_screen.dart';
import '../marketplace/app/modules/categoryDetailPage/bindings/category_detail_page_binding.dart';
import '../marketplace/app/modules/categoryDetailPage/views/category_detail_page_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.MARKET_PLACE_HOME;
  static const PET_FOOD_DETAILS = Routes.PET_FOOD_DETAILS;

  static final routes = [
    GetPage(
      name: _Paths.MARKET_PLACE_HOME,
      page: () => MarketPlaceHomeView(),
      binding: MarketPlaceHomeBinding(),
    ),
    GetPage(
      name: _Paths.CATEGORY_DETAIL_PAGE,
      page: () => const CategoryDetailPageView(),
      binding: CategoryDetailPageBinding(),
    ),
    GetPage(
      name: _Paths.PET_FOOD_DETAILS,
      page: () => const PetFoodDetails(),
      binding: MarketPlaceHomeBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_DETAILS,
      page: () => ProductDetailsScreen(),
      binding: MarketPlaceHomeBinding(),
    ),
    GetPage(
      name: _Paths.FOSTER_DETAILS,
      page: () => FosterDetailsScreen(),
      binding: MarketPlaceHomeBinding(),
    ),
  ];
}
