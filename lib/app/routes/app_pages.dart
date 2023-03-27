import 'package:get/get.dart';
import '../../app/modules/product_details/bindings/product_details_binding.dart';
import '../../app/modules/product_details/views/product_details_view.dart';
import '../modules/fosters_details/bindings/fosters_details_binding.dart';
import '../modules/fosters_details/views/fosters_details_view.dart';
import '../modules/market_place_home/bindings/market_place_home_binding.dart';
import '../modules/market_place_home/views/market_place_home_view.dart';
import '../modules/pet_food_list/bindings/pet_food_list_binding.dart';
import '../modules/pet_food_list/views/pet_food_list_view.dart';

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
      name: _Paths.FOSTERS_DETAILS,
      page: () => const FostersDetailsView(),
      binding: FostersDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PET_FOOD_LIST,
      page: () => const PetFoodListView(),
      binding: PetFoodListBinding(),
    ),

  ];
}
