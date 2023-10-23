import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mylos_adoption_app/app/core/models/local/argument_model.dart';

import '../../../../const.dart';
import '../../../utils/utils.dart';
import '../../models/add_address.dart';
import '../../models/order_details.dart';
import '../../models/past_order.dart';
import '../../models/server_response/add_to_cart.dart';
import '../../models/server_response/address_list.dart';
import '../../models/server_response/adds_list.dart';
import '../../models/server_response/cart_view.dart';
import '../../models/server_response/category_list.dart';
import '../../models/server_response/check_out.dart';
import '../../models/server_response/create_order.dart';
import '../../models/server_response/error_model.dart';
import '../../models/server_response/productList.dart';
import '../../models/server_response/product_details.dart';

class HttpException implements Exception {
  HttpException(this.response);

  Response<dynamic> response;
}

String handleDioError(Object? error) {
  appPrint("error is =============> ${error.toString()}");
  if (error is DioError) {
    if (error.response?.statusCode == 400) {
      return "Error in Register With statusCode ${error.response?.statusCode}";
    } else {
      return "Something went wrong!";
    }
  }
  return error.toString();
}

class ApiProvider {
  ApiProvider({Dio? dio}) : _dio = dio!;
  final Dio _dio;

  ///==============================================================================
  /// ** Headers **
  ///==============================================================================
  final iv = enc.IV.fromLength(8);
  final encrypter = enc.Encrypter(enc.Salsa20(enc.Key.fromLength(32)));

  Future<Options> _httpHeaders() async {
    String token = await getToken();
    if (token != null) {
      return Options(
        headers: {
          'Authorization': 'Token $token',
          'Accept': 'application/json',
        },
      );
    } else {
      return Future.value(
        Options(
          headers: {
            'Accept': 'application/json',
          },
        ),
      );
    }
  }

  ///==============================================================================
  /// ** Get Token **
  ///==============================================================================
  Future<String> getToken() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    return Future.value(token);
  }

  ///==============================================================================
  /// ** Get Method Without Param **
  ///==============================================================================
  Future<Response> getCall(String url, {String? fullUrl}) async {
    String uri = Constants.baseUrl + url;
    final Response response = await _dio.get(fullUrl == null ? uri : fullUrl,
        options: await _httpHeaders());
    throwIfNoSuccess(response);
    return response;
  }

  ///==============================================================================
  /// ** Get Method With Param **
  ///==============================================================================
  Future<Response<dynamic>> getWithParam(
    String url,
    dynamic data,
  ) async {
    String uri = Constants.baseUrl + url;
    final Response<dynamic> response = await _dio.get(uri,
        queryParameters: data as Map<String, dynamic>,
        options: await _httpHeaders());
    throwIfNoSuccess(response);
    return response;
  }

  ///==============================================================================
  /// ** Post Method **
  ///==============================================================================
  Future<Response<dynamic>> postCall(String url,
      {Map<String, dynamic>? data}) async {
    String uri = Constants.baseUrl + url;
    Response<dynamic> response = await _dio.post(uri,
        data: data == null ? FormData() : FormData.fromMap(data),
        options: await _httpHeaders());

    return response;
  }

  ///==============================================================================
  /// ** DEV  Post Method **
  ///==============================================================================
  Future<Response<dynamic>> devPostCall(String url,
      {Map<String, dynamic>? data}) async {
    String uri = Constants.baseUrl + url;
    Response<dynamic> response = await _dio.post(uri,
        data: data == null ? FormData() : FormData.fromMap(data),
        options: await _httpHeaders());

    return response;
  }

  ///==============================================================================
  /// ** Post Method Without Data **
  ///==============================================================================
  Future<Response<dynamic>> postWithOutParam(
    String url,
  ) async {
    String uri = Constants.baseUrl + url;
    Response<dynamic> response =
        await _dio.post(uri, options: await _httpHeaders());
    throwIfNoSuccess(response);
    return response;
  }

  ///==============================================================================
  /// ** Patch Method Without Data **
  ///==============================================================================
  Future<Response<dynamic>> patchCall(String url,
      {Map<String, dynamic>? data}) async {
    String uri = Constants.baseUrl + url;
    Response<dynamic> response = await _dio.patch(uri,
        data: data == null ? FormData() : FormData.fromMap(data),
        options: await _httpHeaders());

    return response;
  }

  ///==============================================================================
  /// ** Delete Method Without Data **
  ///==============================================================================
  Future<Response<dynamic>> deleteCall(
    String url,
  ) async {
    String uri = Constants.baseUrl + url;
    final Response<dynamic> response =
        await _dio.delete(uri, options: await _httpHeaders());
    throwIfNoSuccess(response);
    return response;
  }

  ///==============================================================================
  /// ** Delete Method Without Data **
  ///==============================================================================
  Future<Response<dynamic>> deleteWithData(String url,
      {Map<String, dynamic>? data}) async {
    String uri = Constants.baseUrl + url;
    final Response<dynamic> response =
        await _dio.delete(uri, data: data, options: await _httpHeaders());
    throwIfNoSuccess(response);
    return response;
  }

  ///==============================================================================
  /// ** Put Method With Param **
  ///==============================================================================
  Future<Response<dynamic>> putAPICall(String url, dynamic data) async {
    String uri = Constants.baseUrl + url;
    final Response<dynamic> response =
        await _dio.put(uri, data: data, options: await _httpHeaders());
    throwIfNoSuccess(response);
    return response;
  }

  ///==============================================================================
  /// ** Put Method Without Param **
  ///==============================================================================
  Future<Response<dynamic>> putAPICallWithOutParams(String url) async {
    String uri = Constants.baseUrl + url;
    final Response<dynamic> response =
        await _dio.put(uri, options: await _httpHeaders());
    throwIfNoSuccess(response);
    return response;
  }

  ///==============================================================================
  /// ** Call Exception **
  ///==============================================================================
  void throwIfNoSuccess(response) {
    appPrint("Response statusCode==================> ${response.statusCode}");
    if (response.statusCode! < 200 || response.statusCode! > 299) {
      throw HttpException(response);
    }
  }

  void throwIfNoSuccessInMultipart(response) {
    appPrint("Response statusCode==================> ${response["code"]}");
    if (response["code"]! > 100 || response["code"]! >= 500) {
      appPrint(response["code"]);
      throw HttpException(response);
    }
  }

//==============================================================================
// ** Get CateGory List **
//==============================================================================
  Future<CategoryList?> getCategoryList() async {
    try {
      final res = await getCall("/api/categories/list/");
      return CategoryList.fromJson(res.data);
    } catch (error) {
      handleDioError(error);
    }
    return null;
  }

//==============================================================================
// ** Get Adds List **
//==============================================================================
  Future<AddsList?> getAddsList() async {
    try {
      final res = await getCall("/api/ads/");
      return AddsList.fromJson(res.data);
    } catch (error) {
      handleDioError(error);
    }
    return null;
  }

//==============================================================================
// ** Get Product List **
//==============================================================================
  Future<ProductList?> getProductList({required int id}) async {
    try {
      final res = await getCall("/api/products/list/?category_id=$id");
      return ProductList.fromJson(res.data);
    } catch (error) {
      handleDioError(error);
    }
    return null;
  }

//==============================================================================
// ** Get Product Details **
//==============================================================================
  Future<ProductDetails?> getProductDetails(int id) async {
    try {
      final res = await getCall("/api/products/$id");
      return ProductDetails.fromJson(res.data);
    } catch (error) {
      handleDioError(error);
    }
    return null;
  }

//==============================================================================
// ** Add to cart **
//==============================================================================
  Future<Either<Failure, AddToCart>> addToCart(int id, int quantity) async {
    try {
      Response res = await postCall("/api/order/cart/",
          data: {"product_id": id, "quantity": quantity});
      return Right(AddToCart.fromJson(res.data));
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

//==============================================================================
// ** Cart List **
//==============================================================================
  Future<Either<Failure, CartData>> cartList({String? coupon}) async {
    try {
      Response res = await postCall("/api/order/my-cart-items/",
          data: coupon == null ? null : {"coupon_code": coupon});
      return Right(CartData.fromJson(res.data));
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

//==============================================================================
// ** Empty Cart **
//==============================================================================
  Future<void> emptyCart(int id) async {
    try {
      await deleteCall("/api/order/cart/$id/");
    } catch (e) {
      handleDioError(e);
    }
  }

//==============================================================================
// ** Update item in Cart **
//==============================================================================
  Future<void> updateCartItem(String cartId,
      {String? productId, String? quantity}) async {
    try {
      await patchCall("/api/order/cart/$cartId/",
          data: {"product_id": productId, "quantity": quantity});
    } catch (e) {
      handleDioError(e);
    }
  }

//==============================================================================
// ** Delete item in Cart **
//==============================================================================
  Future<void> deleteCartItem(String cartId) async {
    try {
      await deleteWithData(
        "/api/order/cart/$cartId/",
      );
    } catch (e) {
      handleDioError(e);
    }
  }

//==============================================================================
// ** Get Address List **
//==============================================================================
  Future<Either<Failure, GetAddressList>> getAddressList(
      {String? fullUrl}) async {
    try {
      Response res = await getCall("/api/profile/address/", fullUrl: fullUrl);
      return Right(GetAddressList.fromJson(res.data));
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

//==============================================================================
// ** Cart Check Out **
//==============================================================================
  Future<Either<Failure, CheckOutModel>> checkOut(
      String orderID, String amount) async {
    try {
      Response res = await postCall("/api/payments/initiate/", data: {
        "orderId": "$orderID",
        "txnAmount": "$amount",
        "txnCurrency": "INR",
        "custmerId": "CUST_001",
        "staging": true
      });

      return Right(CheckOutModel.fromJson(res.data));
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

//==============================================================================
// ** Add Address **
//==============================================================================
  Future<Either<Failure, AddAddressResponse>> addAddress(
      UpdateAddressArgument data) async {
    try {
      Response res = await postCall("/api/profile/address/", data: {
        "fullname": data.fullName,
        "house_no": data.houseNo,
        "address1": data.address1,
        "zip_code": data.zipCode,
        "mobile_no": data.mobileNo,
        "city": data.city,
        "state": data.state,
        "country": data.country,
        "address_type": data.addressType
      });
      return Right(AddAddressResponse.fromJson(res.data));
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

//==============================================================================
// ** Update Address **
//==============================================================================

  Future<Either<Failure, AddAddressResponse>> updateAddress(
      UpdateAddressArgument data) async {
    try {
      Response res = await patchCall("/api/profile/address/${data.id}/", data: {
        "fullname": data.fullName,
        "house_no": data.houseNo,
        "address1": data.address1,
        "zip_code": data.zipCode,
        "mobile_no": data.mobileNo,
        "city": data.city,
        "state": data.state,
        "country": data.country,
        "address_type": data.addressType
      });
      return Right(AddAddressResponse.fromJson(res.data));
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

  Future<Either<Failure, CreateOrder>> createOrderAndID(
      selectedAddressID, coupon) async {
    try {
      if (coupon == null || coupon == "") {
        Response res = await postCall("/api/order/checkout/", data: {
          "shipping_address": selectedAddressID,
        });
        return Right(CreateOrder.fromJson(res.data));
      } else {
        Response res = await postCall("/api/order/checkout/", data: {
          "shipping_address": selectedAddressID,
          "coupon_code": coupon
        });
        return Right(CreateOrder.fromJson(res.data));
      }
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

//==============================================================================
// ** Get Past Orders **
//==============================================================================
  Future<Either<Failure, PastOrder>> pastOrder() async {
    try {
      Response res = await getCall("/api/order/list/");
      return Right(PastOrder.fromJson(res.data));
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

  Future<Either<Failure, OrderDetails>> getOrderDetails(String id) async {
    try {
      Response res = await getCall("/api/order/${id}/");
      return Right(OrderDetails.fromJson(res.data));
    } catch (e) {
      handleDioError(e);
      return Left(Failure(error: e.toString()));
    }
  }

  //==============================================================================
// ** cancelOrder**
//==============================================================================
  Future<void> cancelOrder(String orderID) async {
    try {
      await putAPICallWithOutParams(
        "/api/order/cancel/${orderID}/",
      );
    } catch (e) {
      handleDioError(e);
    }
  }
}
