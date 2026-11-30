import 'package:fashion_store/core/theme/app_theme.dart';
import 'package:fashion_store/features/store/data/datasources/store_remote_data_source.dart';
import 'package:fashion_store/features/store/data/repositories/store_repository_impl.dart';
import 'package:fashion_store/features/store/domain/repositories/store_repository.dart';
import 'package:fashion_store/features/store/domain/usecases/get_catalog.dart';
import 'package:fashion_store/features/store/domain/usecases/get_favorite_ids.dart';
import 'package:fashion_store/features/store/domain/usecases/get_home.dart';
import 'package:fashion_store/features/store/domain/usecases/get_product_details.dart';
import 'package:fashion_store/features/store/presentation/cubits/favorites/favorites_cubit.dart';
import 'package:fashion_store/features/store/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

void main() {
  final repository = StoreRepositoryImpl(
    StoreRemoteDataSourceImpl(http.Client()),
  );
  runApp(GemStoreApp(repository: repository));
}

class GemStoreApp extends StatelessWidget {
  const GemStoreApp({super.key, required this.repository});

  final StoreRepository repository;

  @override
  Widget build(BuildContext context) {
    final getCatalog = GetCatalog(repository);
    final getFavoriteIds = GetFavoriteIds(repository);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<GetHome>(create: (_) => GetHome(repository)),
        RepositoryProvider<GetCatalog>.value(value: getCatalog),
        RepositoryProvider<GetProductDetails>(
          create: (_) => GetProductDetails(repository, getCatalog),
        ),
      ],
      child: BlocProvider(
        create: (_) => FavoritesCubit(getFavoriteIds)..load(),
        child: MaterialApp(
          title: 'GemStore',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
