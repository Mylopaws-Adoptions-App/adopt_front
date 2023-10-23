import 'package:dartz/dartz.dart';
import 'package:mylos_adoption_app/app/core/models/add_address.dart';
import 'package:mylos_adoption_app/app/core/models/local/argument_model.dart';
import 'package:mylos_adoption_app/app/core/models/order_details.dart';
import 'package:mylos_adoption_app/app/core/models/past_order.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/add_to_cart.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/address_list.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/adds_list.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/cart_view.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/category_list.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/check_out.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/create_order.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/productList.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/product_details.dart';

import '../../models/server_response/error_model.dart';
import '../network/api_provider.dart';
import 'user_repo.dart';

class UserRepoImpl extends DcgRepository {
  UserRepoImpl({required ApiProvider apiProvider}) : _apiProvider = apiProvider;

  final ApiProvider _apiProvider;

  @override
  Future<CategoryList?> getCategoryList() {
    return _apiProvider.getCategoryList();
  }

  @override
  Future<AddsList?> getAddsList() {
    return _apiProvider.getAddsList();
  }

  @override
  Future<ProductList?> getProductList({int? id}) {
    return _apiProvider.getProductList( id: id ?? 0);
  }

  @override
  Future<ProductDetails?> getProductDetails(int id) {
    return _apiProvider.getProductDetails(id);
  }



  @override
  Future<Either<Failure, AddToCart?>> addToCart(int id, int quantity) {
    return _apiProvider.addToCart(id, quantity);
  }

  @override
  Future<Either<Failure, CartData>> cartList({String? coupon}) {
return _apiProvider.cartList(coupon:coupon );
  }

  @override
  Future<void> emptyCart( int id) {
   return _apiProvider.emptyCart(id);
  }

  @override
  Future<void> updateCartItem(String cartId, {String? productId, String? quantity}) {
   return  _apiProvider.updateCartItem(cartId,productId:productId,quantity: quantity );
  }


  @override
  Future<void> deleteCartItem(String cartId) {
    return _apiProvider.deleteCartItem(cartId);
  }

  @override
  Future<Either<Failure, GetAddressList>> getAddressList({String? fullUrl}) {
    return _apiProvider.getAddressList(fullUrl:fullUrl );
  }


    @override
  Future<Either<Failure, CheckOutModel>> cartCheckOut(String orderId, String amount) {
      return _apiProvider.checkOut(orderId, amount,);
  }

  @override
  Future<Either<Failure, AddAddressResponse>> addAddress(UpdateAddressArgument data) {
    return _apiProvider.addAddress(data);
  }

  @override
  Future<Either<Failure, AddAddressResponse>> updateAddress(UpdateAddressArgument data) {
    return _apiProvider.updateAddress(data);
  }

  @override
  Future<Either<Failure, CreateOrder>> createOrder(int selectedAddressID, String? coupon) {
    return _apiProvider.createOrderAndID(selectedAddressID, coupon,);
  }
  @override
  Future<Either<Failure, PastOrder>> pastOrder() {
    return _apiProvider.pastOrder();
  }
  @override
  Future<Either<Failure, OrderDetails>> getOrderDetails(String orderId) {
    return _apiProvider.getOrderDetails(orderId);
  }

  @override
  Future<void> cancelOrder(String id) {
    return _apiProvider.cancelOrder(id);
  }
}
