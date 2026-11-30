import 'package:fashion_store/features/store/domain/entities/product.dart';
import 'package:fashion_store/features/store/domain/entities/review.dart';

class ProductColor {
  const ProductColor({
    required this.id,
    required this.name,
    required this.argb,
  });

  final String id;
  final String name;
  final int argb;
}

class RatingShare {
  const RatingShare({required this.stars, required this.percentage});

  final int stars;
  final double percentage;
}

class ProductActions {
  const ProductActions({
    required this.isFavorite,
    required this.canAddToCart,
    required this.addToCartLabel,
  });

  static const defaults = ProductActions(
    isFavorite: false,
    canAddToCart: true,
    addToCartLabel: 'Add To Cart',
  );

  final bool isFavorite;
  final bool canAddToCart;
  final String addToCartLabel;
}

class ProductDetails {
  const ProductDetails({
    required this.product,
    required this.galleryImageUrls,
    required this.rating,
    required this.ratingCount,
    required this.reviewCount,
    required this.description,
    required this.descriptionExpanded,
    required this.availableColors,
    required this.selectedColorId,
    required this.availableSizes,
    required this.selectedSize,
    required this.sizeAvailability,
    required this.ratingBreakdown,
    required this.reviews,
    required this.similarProducts,
    required this.actions,
  });

  factory ProductDetails.basic(Product product) {
    return ProductDetails(
      product: product,
      galleryImageUrls: [product.imageUrl],
      rating: 0,
      ratingCount: 0,
      reviewCount: 0,
      description: '',
      descriptionExpanded: false,
      availableColors: const [],
      selectedColorId: null,
      availableSizes: const [],
      selectedSize: null,
      sizeAvailability: const {},
      ratingBreakdown: const [],
      reviews: const [],
      similarProducts: const [],
      actions: ProductActions.defaults,
    );
  }

  final Product product;
  final List<String> galleryImageUrls;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<ProductColor> availableColors;
  final String? selectedColorId;
  final List<String> availableSizes;
  final String? selectedSize;
  final Map<String, bool> sizeAvailability;
  final List<RatingShare> ratingBreakdown;
  final List<Review> reviews;
  final List<Product> similarProducts;
  final ProductActions actions;

  bool isSizeAvailable(String size) => sizeAvailability[size] ?? false;
}
