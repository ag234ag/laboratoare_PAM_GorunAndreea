import 'dart:convert';
import 'dart:io';

import 'package:fashion_store/core/error/failure.dart';
import 'package:fashion_store/features/store/data/datasources/store_remote_data_source.dart';
import 'package:fashion_store/features/store/data/repositories/store_repository_impl.dart';
import 'package:fashion_store/features/store/domain/entities/catalog_product.dart';
import 'package:fashion_store/features/store/domain/usecases/get_catalog.dart';
import 'package:fashion_store/features/store/domain/usecases/get_favorite_ids.dart';
import 'package:fashion_store/features/store/domain/usecases/get_home.dart';
import 'package:fashion_store/features/store/domain/usecases/get_product_details.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

typedef _Handler = Future<http.Response> Function(http.Request request);

String _fixture(String name) => File('test/fixtures/$name').readAsStringSync();

Map<String, dynamic> _raw(String name) =>
    jsonDecode(_fixture(name)) as Map<String, dynamic>;

http.Response _json(String body, [int status = 200]) => http.Response(
  body,
  status,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

Future<http.Response> _serveFixtures(http.Request request) async => _json(
  request.url.path == '/feed'
      ? _fixture('feed.json')
      : _fixture('feed_details.json'),
);

class _Api {
  _Api({_Handler? handler}) {
    repository = StoreRepositoryImpl(
      StoreRemoteDataSourceImpl(
        MockClient((request) {
          requests.add(request.url);
          return (handler ?? _serveFixtures)(request);
        }),
        baseUrl: 'https://api.test',
        timeout: const Duration(milliseconds: 500),
      ),
    );
    getHome = GetHome(repository);
    getCatalog = GetCatalog(repository);
    getProductDetails = GetProductDetails(repository, getCatalog);
    getFavoriteIds = GetFavoriteIds(repository);
  }

  final List<Uri> requests = [];
  late final StoreRepositoryImpl repository;
  late final GetHome getHome;
  late final GetCatalog getCatalog;
  late final GetProductDetails getProductDetails;
  late final GetFavoriteIds getFavoriteIds;
}

List<Map<String, dynamic>> _list(Object? value) =>
    (value as List).cast<Map<String, dynamic>>();

void main() {
  group('oracle: catalog vs raw API payloads', () {
    final feed = _raw('feed.json');
    final detailsProduct =
        _raw('feed_details.json')['product'] as Map<String, dynamic>;

    test('every product entry lands in the catalog exactly once', () async {
      final sources = <String, List<Map<String, dynamic>>>{
        'featureProducts': _list(feed['featureProducts']),
        'recommended': _list(feed['recommended']),
        'details.product': [detailsProduct],
        'similarProducts': _list(detailsProduct['similarProducts']),
      };
      final rawEntries = sources.values.expand((e) => e).toList();
      final firstById = <String, Map<String, dynamic>>{};
      for (final entry in rawEntries) {
        firstById.putIfAbsent(entry['id'] as String, () => entry);
      }
      final duplicates = rawEntries.length - firstById.length;

      final catalog = await _Api().getCatalog();
      final byId = {for (final c in catalog) c.product.id: c.product};

      expect(catalog.length, byId.length, reason: 'duplicate ids in catalog');
      expect(
        catalog.length + duplicates,
        rawEntries.length,
        reason: 'processed + merged duplicates must equal raw total',
      );
      expect(byId.keys.toSet(), firstById.keys.toSet());
      for (final MapEntry(key: id, value: entry) in firstById.entries) {
        final product = byId[id]!;
        expect(product.name, entry['name'], reason: id);
        expect(product.price, (entry['price'] as num).toDouble(), reason: id);
        expect(
          product.imageUrl,
          entry['imageUrl'] ?? entry['mainImageUrl'],
          reason: id,
        );
      }
    });

    test('collection tags match the payload section of each product', () async {
      Set<String> ids(List<Map<String, dynamic>> items) => {
        for (final p in items) p['id'] as String,
      };
      final catalog = await _Api().getCatalog();
      Set<String> tagged(ProductCollection c) => {
        for (final p in catalog)
          if (p.collections.contains(c)) p.product.id,
      };

      expect(
        tagged(ProductCollection.featured),
        ids(_list(feed['featureProducts'])),
      );
      expect(
        tagged(ProductCollection.recommended),
        ids(_list(feed['recommended'])),
      );
      expect(
        tagged(ProductCollection.similar),
        ids(_list(detailsProduct['similarProducts'])),
      );
    });

    test('home and details reflect the payload values', () async {
      final api = _Api();
      final home = await api.getHome();
      expect(home.storeName, feed['storeName']);
      expect(
        home.categories.map((c) => c.id),
        _list(feed['categories']).map((c) => c['id']),
      );
      expect(
        home.topCollections.map((p) => p.title),
        _list(feed['topCollections']).map((p) => p['title']),
      );
      expect(
        home.categoryPromos.map((p) => p.id),
        _list(feed['categoryPromos']).map((p) => p['id']),
      );
      expect(home.heroBanner.title, (feed['heroBanner'] as Map)['title']);
      expect(home.initialCategoryId, 'women');

      final details = await api.getProductDetails(
        detailsProduct['id'] as String,
      );
      expect(details.product.name, detailsProduct['name']);
      expect(
        details.reviews.map((r) => r.author),
        _list(detailsProduct['reviews']).map((r) => r['author']),
      );
      expect(
        details.availableColors.map((c) => c.id),
        _list(detailsProduct['availableColors']).map((c) => c['id']),
      );
      expect(details.availableColors.first.argb, 0xFFE9C5AC);
      expect(details.selectedColorId, detailsProduct['selectedColor']);
      expect(details.selectedSize, detailsProduct['selectedSize']);
      expect(details.isSizeAvailable('L'), isTrue);
      expect(details.isSizeAvailable('S'), isFalse);
      expect(
        details.galleryImageUrls.length,
        (detailsProduct['galleryImageUrls'] as List).length,
      );
      expect(details.actions.addToCartLabel, 'Add To Cart');
    });

    test('favorite ids come from the details payload flag', () async {
      final actions = detailsProduct['actions'] as Map;
      final favorites = await _Api().getFavoriteIds();
      expect(
        favorites,
        actions['isFavorite'] == true
            ? {detailsProduct['id'] as String}
            : <String>{},
      );
    });
  });

  group('GetProductDetails', () {
    test('resolves a similar product to a basic details object', () async {
      final similar = _list(
        _raw('feed_details.json')['product']['similarProducts'],
      ).first;
      final details = await _Api().getProductDetails(similar['id'] as String);
      expect(details.product.name, similar['name']);
      expect(details.reviews, isEmpty);
    });

    test('throws NotFoundFailure for an unknown id', () {
      expect(_Api().getProductDetails('nope'), throwsA(isA<NotFoundFailure>()));
    });
  });

  group('repository', () {
    test('requests the v1 endpoints', () async {
      final api = _Api();
      await api.getCatalog();
      expect(api.requests.map((u) => u.toString()).toSet(), {
        'https://api.test/feed',
        'https://api.test/feed/details',
      });
    });

    test('caches successful responses', () async {
      final api = _Api();
      await api.getHome();
      await api.getHome();
      await api.getCatalog();
      expect(api.requests.where((u) => u.path == '/feed').length, 1);
    });

    test('a failed request is not cached and can be retried', () async {
      var fail = true;
      final api = _Api(
        handler: (request) async =>
            fail ? _json('{}', 503) : _serveFixtures(request),
      );
      await expectLater(api.getHome(), throwsA(isA<ServerFailure>()));
      fail = false;
      expect((await api.getHome()).storeName, 'GemStore');
    });
  });

  group('failures', () {
    test('non-200 status becomes ServerFailure with the status code', () {
      final api = _Api(handler: (_) async => _json('{}', 500));
      expect(
        api.getHome(),
        throwsA(
          isA<ServerFailure>().having((f) => f.statusCode, 'statusCode', 500),
        ),
      );
    });

    test('invalid JSON becomes ParsingFailure', () {
      final api = _Api(handler: (_) async => _json('{not json'));
      expect(api.getHome(), throwsA(isA<ParsingFailure>()));
    });

    test('missing required field becomes ParsingFailure', () {
      final api = _Api(handler: (_) async => _json('{"storeName": "x"}'));
      expect(api.getHome(), throwsA(isA<ParsingFailure>()));
    });

    test('product without any image becomes ParsingFailure', () {
      final broken = _raw('feed.json');
      (broken['featureProducts'] as List).first
        ..remove('imageUrl')
        ..remove('mainImageUrl');
      final api = _Api(handler: (_) async => _json(jsonEncode(broken)));
      expect(api.getHome(), throwsA(isA<ParsingFailure>()));
    });

    test('invalid color value becomes ParsingFailure', () {
      final broken = _raw('feed_details.json');
      ((broken['product'] as Map)['availableColors'] as List).first['value'] =
          'not-a-color';
      final api = _Api(handler: (_) async => _json(jsonEncode(broken)));
      expect(
        api.repository.getFeaturedProductDetails(),
        throwsA(isA<ParsingFailure>()),
      );
    });

    test('socket error becomes NetworkFailure', () {
      final api = _Api(handler: (_) async => throw const SocketException('x'));
      expect(api.getHome(), throwsA(isA<NetworkFailure>()));
    });

    test('slow server becomes NetworkFailure', () {
      final api = _Api(
        handler: (_) => Future<http.Response>.delayed(
          const Duration(seconds: 2),
          () => _json('{}'),
        ),
      );
      expect(api.getHome(), throwsA(isA<NetworkFailure>()));
    });
  });
}
