import '../network/api_provider.dart';
import 'dcg_repo.dart';

class UserRepoImpl extends DcgRepository {
  UserRepoImpl({required ApiProvider apiProvider}) : _apiProvider = apiProvider;

  final ApiProvider _apiProvider;


}
