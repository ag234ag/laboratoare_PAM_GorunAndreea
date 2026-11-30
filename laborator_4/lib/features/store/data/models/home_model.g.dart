// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeModel _$HomeModelFromJson(Map<String, dynamic> json) => HomeModel(
  storeName: json['storeName'] as String,
  heroBanner: HeroBannerModel.fromJson(
    json['heroBanner'] as Map<String, dynamic>,
  ),
  newCollection: PromoModel.fromJson(
    json['newCollection'] as Map<String, dynamic>,
  ),
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  featureProducts:
      (json['featureProducts'] as List<dynamic>?)
          ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  recommended:
      (json['recommended'] as List<dynamic>?)
          ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  topCollections:
      (json['topCollections'] as List<dynamic>?)
          ?.map((e) => PromoModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  categoryPromos:
      (json['categoryPromos'] as List<dynamic>?)
          ?.map((e) => CategoryPromoModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) =>
    CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      iconUrl: json['iconUrl'] as String,
      selected: json['selected'] as bool? ?? false,
    );

HeroBannerModel _$HeroBannerModelFromJson(Map<String, dynamic> json) =>
    HeroBannerModel(
      id: json['id'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      action: json['action'] as String? ?? '',
      slides: (json['slides'] as num?)?.toInt() ?? 1,
      activeSlide: (json['activeSlide'] as num?)?.toInt() ?? 0,
    );

PromoModel _$PromoModelFromJson(Map<String, dynamic> json) => PromoModel(
  label: json['label'] as String,
  title: json['title'] as String,
  imageUrl: json['imageUrl'] as String,
);

CategoryPromoModel _$CategoryPromoModelFromJson(Map<String, dynamic> json) =>
    CategoryPromoModel(
      id: json['id'] as String,
      category: json['category'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
    );
