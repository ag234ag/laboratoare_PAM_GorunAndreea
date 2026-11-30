import 'package:fashion_store/core/error/failure.dart';
import 'package:fashion_store/features/store/domain/entities/product_details.dart';
import 'package:fashion_store/features/store/domain/repositories/store_repository.dart';
import 'package:fashion_store/features/store/domain/usecases/get_catalog.dart';

class GetProductDetails {
  const GetProductDetails(this._repository, this._getCatalog);

  final StoreRepository _repository;
  final GetCatalog _getCatalog;

  Future<ProductDetails> call(String productId) async {
    final featured = await _repository.getFeaturedProductDetails();
    if (featured.product.id == productId) return featured;

    for (final item in await _getCatalog()) {
      if (item.product.id == productId) {
        return ProductDetails.basic(item.product);
      }
    }
    throw NotFoundFailure(productId);
  }
}
