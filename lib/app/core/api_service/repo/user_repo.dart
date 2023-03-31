import '../../models/server_response/adds_list.dart';
import '../../models/server_response/category_list.dart';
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

  Future<ProductList?> getProductList( {int id});

  Future<ProductDetails?> getProductDetails(int id);
}
