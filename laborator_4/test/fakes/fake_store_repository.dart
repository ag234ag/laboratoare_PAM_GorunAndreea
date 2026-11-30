import 'package:fashion_store/features/store/domain/repositories/store_repository.dart';
import 'package:fashion_store/features/store/domain/entities/catalog_query.dart';
import 'package:fashion_store/features/store/domain/usecases/get_catalog.dart';
import 'package:fashion_store/features/store/domain/usecases/get_favorite_ids.dart';
import 'package:fashion_store/features/store/domain/usecases/get_home.dart';
import 'package:fashion_store/features/store/domain/usecases/get_product_details.dart';
import 'package:fashion_store/features/store/presentation/cubits/catalog/catalog_cubit.dart';
import 'package:fashion_store/features/store/presentation/cubits/details/product_details_cubit.dart';
import 'package:fashion_store/features/store/presentation/cubits/favorites/favorites_cubit.dart';
import 'package:fashion_store/features/store/presentation/cubits/home/home_cubit.dart';
import 'package:fashion_store/features/store/domain/entities/hero_banner.dart';
import 'package:fashion_store/features/store/domain/entities/home_data.dart';
import 'package:fashion_store/features/store/domain/entities/product.dart';
import 'package:fashion_store/features/store/domain/entities/product_details.dart';
import 'package:fashion_store/features/store/domain/entities/promo.dart';
import 'package:fashion_store/features/store/domain/entities/review.dart';
import 'package:fashion_store/features/store/domain/entities/shop_category.dart';

Product product(String id, String name, double price) => Product(
  id: id,
  name: name,
  price: price,
  currency: 'USD',
  imageUrl: 'https://example.com/$id.png',
);

final sweater = product('p1', 'Turtleneck Sweater', 39.99);
final dress = product('p2', 'Long Sleeve Dress', 45);
final hoodie = product('p3', 'White Hoodie', 29);
final top = product('p4', 'Gym Crop Top', 52);

HomeData sampleHome({List<Product>? featured, List<Product>? recommended}) {
  return HomeData(
    storeName: 'GemStore',
    categories: const [
      ShopCategory(
        id: 'women',
        name: 'Women',
        iconUrl: 'https://example.com/w.svg',
        selected: true,
      ),
      ShopCategory(
        id: 'men',
        name: 'Men',
        iconUrl: 'https://example.com/m.svg',
        selected: false,
      ),
    ],
    heroBanner: const HeroBannerData(
      id: 'hero',
      title: 'Autumn Collection 2021',
      imageUrl: 'https://example.com/hero.png',
      action: 'View collection',
      slides: 3,
      activeSlide: 0,
    ),
    featureProducts: featured ?? [sweater, dress],
    newCollection: const Promo(
      label: 'NEW COLLECTION',
      title: 'HANG OUT & PARTY',
      imageUrl: 'https://example.com/new.png',
    ),
    recommended: recommended ?? [hoodie],
    topCollections: const [],
    categoryPromos: const [],
  );
}

ProductDetails sampleDetails({bool isFavorite = false}) {
  return ProductDetails(
    product: sweater,
    galleryImageUrls: [sweater.imageUrl],
    rating: 4.5,
    ratingCount: 10,
    reviewCount: 2,
    description: 'Warm and soft.',
    descriptionExpanded: false,
    availableColors: const [
      ProductColor(id: 'black', name: 'Black', argb: 0xFF000000),
      ProductColor(id: 'beige', name: 'Beige', argb: 0xFFE9C5AC),
    ],
    selectedColorId: 'beige',
    availableSizes: const ['S', 'M', 'L'],
    selectedSize: 'L',
    sizeAvailability: const {'S': false, 'M': true, 'L': true},
    ratingBreakdown: const [RatingShare(stars: 5, percentage: 100)],
    reviews: const [
      Review(
        id: 'r1',
        author: 'Ana',
        avatarUrl: 'https://example.com/a.png',
        rating: 5,
        createdAtLabel: '1m ago',
        text: 'Great',
      ),
    ],
    similarProducts: [dress, top],
    actions: ProductActions(
      isFavorite: isFavorite,
      canAddToCart: true,
      addToCartLabel: 'Add To Cart',
    ),
  );
}

class FakeStoreRepository implements StoreRepository {
  FakeStoreRepository({
    HomeData? home,
    ProductDetails? details,
    Set<String> favoriteIds = const {},
    this.error,
  }) : home = home ?? sampleHome(),
       details =
           details ??
           sampleDetails(isFavorite: favoriteIds.contains(sweater.id));

  final HomeData home;
  final ProductDetails details;
  Object? error;

  Future<T> _respond<T>(T value) async {
    final failure = error;
    if (failure != null) throw failure;
    return value;
  }

  @override
  Future<HomeData> getHome() => _respond(home);

  @override
  Future<ProductDetails> getFeaturedProductDetails() => _respond(details);
}

HomeCubit newHomeCubit(StoreRepository repository) =>
    HomeCubit(GetHome(repository));

CatalogCubit newCatalogCubit(
  StoreRepository repository, {
  CatalogQuery initialQuery = const CatalogQuery(),
  Set<String> favoriteIds = const {},
}) => CatalogCubit(
  GetCatalog(repository),
  initialQuery: initialQuery,
  favoriteIds: favoriteIds,
);

ProductDetailsCubit newDetailsCubit(StoreRepository repository, String id) {
  return ProductDetailsCubit(
    GetProductDetails(repository, GetCatalog(repository)),
    id,
  );
}

FavoritesCubit newFavoritesCubit(StoreRepository repository) =>
    FavoritesCubit(GetFavoriteIds(repository));
