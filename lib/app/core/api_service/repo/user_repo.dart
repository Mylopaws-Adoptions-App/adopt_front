import 'package:dartz/dartz.dart';
import 'package:mylos_adoption_app/app/core/models/local/argument_model.dart';
import 'package:mylos_adoption_app/app/core/models/past_order.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/check_out.dart';

import '../../models/add_address.dart';
import '../../models/order_details.dart';
import '../../models/server_response/add_to_cart.dart';
import '../../models/server_response/address_list.dart';
import '../../models/server_response/adds_list.dart';
import '../../models/server_response/cart_view.dart';
import '../../models/server_response/category_list.dart';
import '../../models/server_response/create_order.dart';
import '../../models/server_response/error_model.dart';
import '../../models/server_response/productList.dart';
import '../../models/server_response/product_details.dart';
import '../network/api_provider.dart';
import '../network/app_dio.dart';
import 'user_repo_impl.dart';

class UserRepo {
  static DcgRepository getInstance() {
    return UserRepoImpl(
      apiProvider: ApiProvider(
        dio: AppDio.getInstance(),
      ),
    );
  }
}

abstract class DcgRepository {
  Future<CategoryList?> getCategoryList();

  Future<AddsList?> getAddsList();

  Future<ProductList?> getProductList({int id});

  Future<ProductDetails?> getProductDetails(int id);

  Future<Either<Failure, AddToCart?>> addToCart(int id, int quantity);

  Future<Either<Failure, CartData>> cartList({String? coupon});

  Future<Either<Failure, GetAddressList>> getAddressList({String? fullUrl});

  Future<Either<Failure, AddAddressResponse>> addAddress(UpdateAddressArgument data);

  Future<Either<Failure, AddAddressResponse>> updateAddress(UpdateAddressArgument data);

  Future<Either<Failure, CheckOutModel>> cartCheckOut(String orderId, String txnAmount);

  Future<Either<Failure, CreateOrder>> createOrder(int selectedAddressID, String? coupon);
  Future<Either<Failure, PastOrder>> pastOrder();

  Future<void> cancelOrder(String id);

  Future<Either<Failure, OrderDetails>> getOrderDetails(String orderId);

  Future<void> emptyCart(int id);

  Future<void> updateCartItem(String cartId, {String? productId, String? quantity});

  Future<void> deleteCartItem(String cartId);
}
