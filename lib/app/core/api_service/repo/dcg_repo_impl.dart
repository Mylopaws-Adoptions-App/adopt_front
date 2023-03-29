import 'package:mylos_adoption_app/app/core/models/server_response/category_list.dart';

import '../network/api_provider.dart';
import 'dcg_repo.dart';

class UserRepoImpl extends DcgRepository {
  UserRepoImpl({required ApiProvider apiProvider}) : _apiProvider = apiProvider;

  final ApiProvider _apiProvider;

  @override
  Future<CategoryList?> getCategoryList() {
    return _apiProvider.getCategoryList();
  }
}
