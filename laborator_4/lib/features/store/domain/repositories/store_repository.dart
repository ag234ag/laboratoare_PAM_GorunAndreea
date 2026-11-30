import 'package:fashion_store/features/store/domain/entities/home_data.dart';
import 'package:fashion_store/features/store/domain/entities/product_details.dart';

abstract interface class StoreRepository {
  Future<HomeData> getHome();

  Future<ProductDetails> getFeaturedProductDetails();
}
