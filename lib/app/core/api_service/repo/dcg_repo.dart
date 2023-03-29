import '../../models/server_response/category_list.dart';
import '../network/api_provider.dart';
import '../network/app_dio.dart';
import 'dcg_repo_impl.dart';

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
}
