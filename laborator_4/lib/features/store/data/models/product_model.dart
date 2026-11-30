import 'package:fashion_store/features/store/domain/entities/product.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable(createToJson: false)
class ProductModel {
  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.currency = 'USD',
    this.imageUrl,
    this.mainImageUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  final String id;
  final String name;
  final double price;
  final String currency;
  final String? imageUrl;
  final String? mainImageUrl;

  Product toEntity() => Product(
    id: id,
    name: name,
    price: price,
    currency: currency,
    imageUrl: (imageUrl ?? mainImageUrl)!,
  );
}
