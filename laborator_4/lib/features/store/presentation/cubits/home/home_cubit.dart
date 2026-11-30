import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fashion_store/features/store/domain/usecases/get_home.dart';
import 'package:fashion_store/features/store/presentation/cubits/error_message.dart';
import 'package:fashion_store/features/store/presentation/cubits/home/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getHome) : super(const HomeLoading());

  final GetHome _getHome;

  Future<void> load() async {
    emit(const HomeLoading());
    try {
      final data = await _getHome();
      if (isClosed) return;
      emit(
        data.hasProducts
            ? HomeSuccess(
                data: data,
                selectedCategoryId: data.initialCategoryId,
              )
            : const HomeEmpty(),
      );
    } catch (error) {
      if (!isClosed) emit(HomeError(errorMessage(error)));
    }
  }

  void selectCategory(String categoryId) {
    final current = state;
    if (current is HomeSuccess) {
      emit(current.copyWith(selectedCategoryId: categoryId));
    }
  }
}
