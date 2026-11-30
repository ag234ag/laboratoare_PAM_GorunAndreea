import 'package:fashion_store/features/store/domain/entities/home_data.dart';
import 'package:fashion_store/features/store/domain/repositories/store_repository.dart';

class GetHome {
  const GetHome(this._repository);

  final StoreRepository _repository;

  Future<HomeData> call() => _repository.getHome();
}
