import 'package:fashion_store/core/error/failure.dart';
import 'package:fashion_store/features/store/data/datasources/store_remote_data_source.dart';
import 'package:fashion_store/features/store/domain/entities/home_data.dart';
import 'package:fashion_store/features/store/domain/entities/product_details.dart';
import 'package:fashion_store/features/store/domain/repositories/store_repository.dart';

class StoreRepositoryImpl implements StoreRepository {
  StoreRepositoryImpl(this._remote);

  final StoreRemoteDataSource _remote;
  final _home = _Memo<HomeData>();
  final _featured = _Memo<ProductDetails>();

  @override
  Future<HomeData> getHome() =>
      _home.get(() async => _toEntity((await _remote.fetchHome()).toEntity));

  @override
  Future<ProductDetails> getFeaturedProductDetails() => _featured.get(
    () async => _toEntity((await _remote.fetchFeaturedProduct()).toEntity),
  );

  T _toEntity<T>(T Function() convert) {
    try {
      return convert();
    } on Object {
      throw const ParsingFailure();
    }
  }
}

class _Memo<T> {
  Future<T>? _pending;

  Future<T> get(Future<T> Function() load) {
    final pending = _pending ??= load();
    return pending.catchError((Object error) {
      _pending = null;
      throw error;
    });
  }
}
