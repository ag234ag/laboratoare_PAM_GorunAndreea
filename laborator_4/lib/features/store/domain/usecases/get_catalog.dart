import 'package:fashion_store/features/store/domain/entities/catalog_product.dart';
import 'package:fashion_store/features/store/domain/entities/home_data.dart';
import 'package:fashion_store/features/store/domain/entities/product.dart';
import 'package:fashion_store/features/store/domain/entities/product_details.dart';
import 'package:fashion_store/features/store/domain/repositories/store_repository.dart';

class GetCatalog {
  const GetCatalog(this._repository);

  final StoreRepository _repository;

  Future<List<CatalogProduct>> call() async {
    final results = await Future.wait<Object>([
      _repository.getHome(),
      _repository.getFeaturedProductDetails(),
    ]);
    return _build(results[0] as HomeData, results[1] as ProductDetails);
  }

  static List<CatalogProduct> _build(HomeData home, ProductDetails details) {
    final products = <String, Product>{};
    final collections = <String, Set<ProductCollection>>{};

    void add(Product product, ProductCollection? collection) {
      products.putIfAbsent(product.id, () => product);
      final tags = collections.putIfAbsent(product.id, () => {});
      if (collection != null) tags.add(collection);
    }

    for (final product in home.featureProducts) {
      add(product, ProductCollection.featured);
    }
    for (final product in home.recommended) {
      add(product, ProductCollection.recommended);
    }
    add(details.product, null);
    for (final product in details.similarProducts) {
      add(product, ProductCollection.similar);
    }

    return [
      for (final entry in products.entries)
        CatalogProduct(
          product: entry.value,
          collections: Set.unmodifiable(collections[entry.key]!),
        ),
    ];
  }
}
