import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fashion_store/core/error/failure.dart';
import 'package:fashion_store/features/store/domain/usecases/get_favorite_ids.dart';

class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit(this._getFavoriteIds) : super(const <String>{});

  final GetFavoriteIds _getFavoriteIds;

  Future<void> load() async {
    try {
      final ids = await _getFavoriteIds();
      if (!isClosed) emit({...ids, ...state});
    } on Failure {
      return;
    }
  }

  bool isFavorite(String productId) => state.contains(productId);

  void toggle(String productId) {
    emit(
      isFavorite(productId)
          ? (Set.of(state)..remove(productId))
          : {...state, productId},
    );
  }
}
