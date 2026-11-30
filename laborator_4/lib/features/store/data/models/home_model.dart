import 'package:fashion_store/features/store/data/models/product_model.dart';
import 'package:fashion_store/features/store/domain/entities/hero_banner.dart';
import 'package:fashion_store/features/store/domain/entities/home_data.dart';
import 'package:fashion_store/features/store/domain/entities/promo.dart';
import 'package:fashion_store/features/store/domain/entities/shop_category.dart';
import 'package:json_annotation/json_annotation.dart';

part 'home_model.g.dart';

@JsonSerializable(createToJson: false)
class HomeModel {
  const HomeModel({
    required this.storeName,
    required this.heroBanner,
    required this.newCollection,
    this.categories = const [],
    this.featureProducts = const [],
    this.recommended = const [],
    this.topCollections = const [],
    this.categoryPromos = const [],
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) =>
      _$HomeModelFromJson(json);

  final String storeName;
  final HeroBannerModel heroBanner;
  final PromoModel newCollection;
  final List<CategoryModel> categories;
  final List<ProductModel> featureProducts;
  final List<ProductModel> recommended;
  final List<PromoModel> topCollections;
  final List<CategoryPromoModel> categoryPromos;

  HomeData toEntity() => HomeData(
    storeName: storeName,
    categories: categories.map((e) => e.toEntity()).toList(growable: false),
    heroBanner: heroBanner.toEntity(),
    featureProducts: featureProducts
        .map((e) => e.toEntity())
        .toList(growable: false),
    newCollection: newCollection.toEntity(),
    recommended: recommended.map((e) => e.toEntity()).toList(growable: false),
    topCollections: topCollections
        .map((e) => e.toEntity())
        .toList(growable: false),
    categoryPromos: categoryPromos
        .map((e) => e.toEntity())
        .toList(growable: false),
  );
}

@JsonSerializable(createToJson: false)
class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.name,
    required this.iconUrl,
    this.selected = false,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  final String id;
  final String name;
  final String iconUrl;
  final bool selected;

  ShopCategory toEntity() =>
      ShopCategory(id: id, name: name, iconUrl: iconUrl, selected: selected);
}

@JsonSerializable(createToJson: false)
class HeroBannerModel {
  const HeroBannerModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.action = '',
    this.slides = 1,
    this.activeSlide = 0,
  });

  factory HeroBannerModel.fromJson(Map<String, dynamic> json) =>
      _$HeroBannerModelFromJson(json);

  final String id;
  final String title;
  final String imageUrl;
  final String action;
  final int slides;
  final int activeSlide;

  HeroBannerData toEntity() => HeroBannerData(
    id: id,
    title: title,
    imageUrl: imageUrl,
    action: action,
    slides: slides,
    activeSlide: activeSlide,
  );
}

@JsonSerializable(createToJson: false)
class PromoModel {
  const PromoModel({
    required this.label,
    required this.title,
    required this.imageUrl,
  });

  factory PromoModel.fromJson(Map<String, dynamic> json) =>
      _$PromoModelFromJson(json);

  final String label;
  final String title;
  final String imageUrl;

  Promo toEntity() => Promo(label: label, title: title, imageUrl: imageUrl);
}

@JsonSerializable(createToJson: false)
class CategoryPromoModel {
  const CategoryPromoModel({
    required this.id,
    required this.category,
    required this.title,
    required this.imageUrl,
  });

  factory CategoryPromoModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryPromoModelFromJson(json);

  final String id;
  final String category;
  final String title;
  final String imageUrl;

  CategoryPromo toEntity() => CategoryPromo(
    id: id,
    category: category,
    title: title,
    imageUrl: imageUrl,
  );
}
