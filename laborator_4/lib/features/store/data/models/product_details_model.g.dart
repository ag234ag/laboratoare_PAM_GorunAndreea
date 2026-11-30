// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductDetailsResponse _$ProductDetailsResponseFromJson(
  Map<String, dynamic> json,
) => ProductDetailsResponse(
  product: ProductDetailsModel.fromJson(
    json['product'] as Map<String, dynamic>,
  ),
);

ProductDetailsModel _$ProductDetailsModelFromJson(Map<String, dynamic> json) =>
    ProductDetailsModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      imageUrl: json['imageUrl'] as String?,
      mainImageUrl: json['mainImageUrl'] as String?,
      galleryImageUrls:
          (json['galleryImageUrls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      ratingCount: (json['ratingCount'] as num?)?.toInt() ?? 0,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      description: json['description'] as String? ?? '',
      descriptionExpanded: json['descriptionExpanded'] as bool? ?? false,
      availableColors:
          (json['availableColors'] as List<dynamic>?)
              ?.map((e) => ColorModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      selectedColor: json['selectedColor'] as String?,
      availableSizes:
          (json['availableSizes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      selectedSize: json['selectedSize'] as String?,
      sizeAvailability:
          (json['sizeAvailability'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as bool),
          ) ??
          const {},
      ratingBreakdown:
          (json['ratingBreakdown'] as List<dynamic>?)
              ?.map((e) => RatingShareModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      reviews:
          (json['reviews'] as List<dynamic>?)
              ?.map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      similarProducts:
          (json['similarProducts'] as List<dynamic>?)
              ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      actions: json['actions'] == null
          ? null
          : ActionsModel.fromJson(json['actions'] as Map<String, dynamic>),
    );

ColorModel _$ColorModelFromJson(Map<String, dynamic> json) => ColorModel(
  id: json['id'] as String,
  name: json['name'] as String,
  value: json['value'] as String,
);

RatingShareModel _$RatingShareModelFromJson(Map<String, dynamic> json) =>
    RatingShareModel(
      stars: (json['stars'] as num).toInt(),
      percentage: (json['percentage'] as num).toDouble(),
    );

ReviewModel _$ReviewModelFromJson(Map<String, dynamic> json) => ReviewModel(
  id: json['id'] as String,
  author: json['author'] as String,
  avatarUrl: json['avatarUrl'] as String,
  rating: (json['rating'] as num).toDouble(),
  text: json['text'] as String,
  createdAtLabel: json['createdAtLabel'] as String? ?? '',
);

ActionsModel _$ActionsModelFromJson(Map<String, dynamic> json) => ActionsModel(
  isFavorite: json['isFavorite'] as bool? ?? false,
  canAddToCart: json['canAddToCart'] as bool? ?? true,
  addToCartLabel: json['addToCartLabel'] as String? ?? 'Add To Cart',
);
