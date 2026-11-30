import 'package:fashion_store/features/store/domain/entities/hero_banner.dart';

import 'package:fashion_store/features/store/domain/entities/product.dart';
import 'package:fashion_store/features/store/domain/entities/promo.dart';
import 'package:fashion_store/features/store/domain/entities/shop_category.dart';

class HomeData {
  const HomeData({
    required this.storeName,
    required this.categories,
    required this.heroBanner,
    required this.featureProducts,
    required this.newCollection,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  final String storeName;
  final List<ShopCategory> categories;
  final HeroBannerData heroBanner;
  final List<Product> featureProducts;
  final Promo newCollection;
  final List<Product> recommended;
  final List<Promo> topCollections;
  final List<CategoryPromo> categoryPromos;

  bool get hasProducts => featureProducts.isNotEmpty || recommended.isNotEmpty;

  String? get initialCategoryId {
    for (final category in categories) {
      if (category.selected) return category.id;
    }
    return categories.isEmpty ? null : categories.first.id;
  }
}
