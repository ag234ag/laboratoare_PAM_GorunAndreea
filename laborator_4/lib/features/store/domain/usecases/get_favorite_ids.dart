import 'package:fashion_store/features/store/domain/repositories/store_repository.dart';

class GetFavoriteIds {
  const GetFavoriteIds(this._repository);

  final StoreRepository _repository;

  Future<Set<String>> call() async {
    final details = await _repository.getFeaturedProductDetails();
    return {if (details.actions.isFavorite) details.product.id};
  }
}
