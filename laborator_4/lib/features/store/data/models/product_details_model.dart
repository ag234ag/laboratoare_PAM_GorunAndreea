import 'package:fashion_store/features/store/data/models/product_model.dart';
import 'package:fashion_store/features/store/domain/entities/product_details.dart';
import 'package:fashion_store/features/store/domain/entities/review.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_details_model.g.dart';

@JsonSerializable(createToJson: false)
class ProductDetailsResponse {
  const ProductDetailsResponse({required this.product});

  factory ProductDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsResponseFromJson(json);

  final ProductDetailsModel product;
}

@JsonSerializable(createToJson: false)
class ProductDetailsModel {
  const ProductDetailsModel({
    required this.id,
    required this.name,
    required this.price,
    this.currency = 'USD',
    this.imageUrl,
    this.mainImageUrl,
    this.galleryImageUrls = const [],
    this.rating = 0,
    this.ratingCount = 0,
    this.reviewCount = 0,
    this.description = '',
    this.descriptionExpanded = false,
    this.availableColors = const [],
    this.selectedColor,
    this.availableSizes = const [],
    this.selectedSize,
    this.sizeAvailability = const {},
    this.ratingBreakdown = const [],
    this.reviews = const [],
    this.similarProducts = const [],
    this.actions,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsModelFromJson(json);

  final String id;
  final String name;
  final double price;
  final String currency;
  final String? imageUrl;
  final String? mainImageUrl;
  final List<String> galleryImageUrls;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<ColorModel> availableColors;
  final String? selectedColor;
  final List<String> availableSizes;
  final String? selectedSize;
  final Map<String, bool> sizeAvailability;
  final List<RatingShareModel> ratingBreakdown;
  final List<ReviewModel> reviews;
  final List<ProductModel> similarProducts;
  final ActionsModel? actions;

  ProductDetails toEntity() {
    final product = ProductModel(
      id: id,
      name: name,
      price: price,
      currency: currency,
      imageUrl: imageUrl,
      mainImageUrl: mainImageUrl,
    ).toEntity();

    return ProductDetails(
      product: product,
      galleryImageUrls: [
        product.imageUrl,
        ...galleryImageUrls.where((url) => url != product.imageUrl),
      ],
      rating: rating,
      ratingCount: ratingCount,
      reviewCount: reviewCount,
      description: description,
      descriptionExpanded: descriptionExpanded,
      availableColors: availableColors
          .map((e) => e.toEntity())
          .toList(growable: false),
      selectedColorId: selectedColor,
      availableSizes: availableSizes,
      selectedSize: selectedSize,
      sizeAvailability: sizeAvailability,
      ratingBreakdown: ratingBreakdown
          .map((e) => e.toEntity())
          .toList(growable: false),
      reviews: reviews.map((e) => e.toEntity()).toList(growable: false),
      similarProducts: similarProducts
          .map((e) => e.toEntity())
          .toList(growable: false),
      actions: actions?.toEntity() ?? ProductActions.defaults,
    );
  }
}

@JsonSerializable(createToJson: false)
class ColorModel {
  const ColorModel({required this.id, required this.name, required this.value});

  factory ColorModel.fromJson(Map<String, dynamic> json) =>
      _$ColorModelFromJson(json);

  final String id;
  final String name;
  final String value;

  ProductColor toEntity() => ProductColor(
    id: id,
    name: name,
    argb: int.parse('FF${value.replaceFirst('#', '')}', radix: 16),
  );
}

@JsonSerializable(createToJson: false)
class RatingShareModel {
  const RatingShareModel({required this.stars, required this.percentage});

  factory RatingShareModel.fromJson(Map<String, dynamic> json) =>
      _$RatingShareModelFromJson(json);

  final int stars;
  final double percentage;

  RatingShare toEntity() => RatingShare(stars: stars, percentage: percentage);
}

@JsonSerializable(createToJson: false)
class ReviewModel {
  const ReviewModel({
    required this.id,
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.text,
    this.createdAtLabel = '',
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  final String id;
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  Review toEntity() => Review(
    id: id,
    author: author,
    avatarUrl: avatarUrl,
    rating: rating,
    createdAtLabel: createdAtLabel,
    text: text,
  );
}

@JsonSerializable(createToJson: false)
class ActionsModel {
  const ActionsModel({
    this.isFavorite = false,
    this.canAddToCart = true,
    this.addToCartLabel = 'Add To Cart',
  });

  factory ActionsModel.fromJson(Map<String, dynamic> json) =>
      _$ActionsModelFromJson(json);

  final bool isFavorite;
  final bool canAddToCart;
  final String addToCartLabel;

  ProductActions toEntity() => ProductActions(
    isFavorite: isFavorite,
    canAddToCart: canAddToCart,
    addToCartLabel: addToCartLabel,
  );
}
