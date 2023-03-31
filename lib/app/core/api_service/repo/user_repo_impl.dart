import 'package:mylos_adoption_app/app/core/models/server_response/adds_list.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/category_list.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/productList.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/product_details.dart';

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
}
