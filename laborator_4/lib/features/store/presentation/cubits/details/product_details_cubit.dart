import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fashion_store/features/store/domain/usecases/get_product_details.dart';
import 'package:fashion_store/features/store/presentation/cubits/error_message.dart';
import 'package:fashion_store/features/store/presentation/cubits/details/product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._getProductDetails, this.productId)
    : super(const ProductDetailsLoading());

  final GetProductDetails _getProductDetails;
  final String productId;

  Future<void> load() async {
    emit(const ProductDetailsLoading());
    try {
      final details = await _getProductDetails(productId);
      if (!isClosed) emit(ProductDetailsSuccess.initial(details));
    } catch (error) {
      if (!isClosed) emit(ProductDetailsError(errorMessage(error)));
    }
  }

  void selectColor(String colorId) {
    final current = state;
    if (current is! ProductDetailsSuccess) return;
    final exists = current.details.availableColors.any((c) => c.id == colorId);
    if (exists) emit(current.copyWith(selectedColorId: colorId));
  }

  void selectSize(String size) {
    final current = state;
    if (current is! ProductDetailsSuccess) return;
    if (current.details.isSizeAvailable(size)) {
      emit(current.copyWith(selectedSize: size));
    }
  }

  void toggleDescription() {
    final current = state;
    if (current is ProductDetailsSuccess) {
      emit(current.copyWith(descriptionExpanded: !current.descriptionExpanded));
    }
  }
}
