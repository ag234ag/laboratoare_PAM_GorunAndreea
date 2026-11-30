# GemStore - Lab 4

REST API (http) + JSON serialization (json_serializable) + Clean Architecture + Cubit.

API: `https://test-api-jlbn.onrender.com/lab2026/v1` (`/feed`, `/feed/details`). Suprascriere: `--dart-define=API_BASE_URL=...`.

## Structura

```
lib/
  core/                     comun: theme, widgete reutilizabile, Failure, ApiConfig
  features/store/
    domain/                 Dart pur, fara Flutter/http/json
      entities/             HomeData, Product, ProductDetails, CatalogQuery...
      repositories/         StoreRepository (interfata)
      usecases/             GetHome, GetCatalog, GetProductDetails, GetFavoriteIds
    data/
      models/               DTO-uri @JsonSerializable + toEntity()
      datasources/          StoreRemoteDataSource (http, timeout, erori -> Failure)
      repositories/         StoreRepositoryImpl (mapare DTO -> entitate, cache in memorie)
    presentation/
      cubits/               HomeCubit, CatalogCubit, ProductDetailsCubit, FavoritesCubit
      screens/ widgets/
```

Dependente: presentation -> domain <- data. Domain nu stie de nimeni.

## Fluxul datelor

1. `HomeScreen` creeaza `HomeCubit..load()` -> emite `HomeLoading` (UI: `LoadingView`).
2. `HomeCubit` apeleaza `GetHome()` (use case) -> `StoreRepository.getHome()` (interfata din domain).
3. `StoreRepositoryImpl` cere `StoreRemoteDataSource.fetchHome()`.
4. Data source face `GET /feed` (timeout 60s, serverul gratuit Render adoarme), verifica statusul, decodeaza UTF-8.
5. `jsonDecode` + `HomeModel.fromJson` ruleaza in izolat (`compute`) -> DTO.
6. Repository-ul converteaza DTO -> entitate (`toEntity()`) si memoreaza rezultatul.
7. Cubit-ul emite `HomeSuccess` / `HomeEmpty`, `BlocBuilder` redeseneaza ecranul. Erorile (`NetworkFailure`, `ServerFailure`, `ParsingFailure`) devin `HomeError(message)` cu buton "Try again".

Catalogul (`GetCatalog`) combina `/feed` si `/feed/details` (produse featured, recommended, produsul din detalii si similare), iar `GetProductDetails` returneaza detaliile complete pentru produsul din `/feed/details` si detalii de baza pentru restul.

## Comenzi

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # genereaza *.g.dart
flutter test
flutter run
```

Nota: API-ul nu trimite headere CORS, deci pe web (Chrome) cererile sunt blocate. Rulati pe Android/Windows.
