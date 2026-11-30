import 'dart:io';

import 'package:fashion_store/features/store/data/datasources/store_remote_data_source.dart';
import 'package:fashion_store/features/store/data/repositories/store_repository_impl.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:fashion_store/main.dart';
import 'package:fashion_store/features/store/presentation/screens/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_http.dart';

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
  }
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() => HttpOverrides.global = FakeHttpOverrides());

  for (final width in [390.0, 360.0, 320.0]) {
    testWidgets('real API payload renders without layout errors at $width', (
      tester,
    ) async {
      tester.view
        ..physicalSize = Size(width, 800)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final repository = StoreRepositoryImpl(
        StoreRemoteDataSourceImpl(
          MockClient(
            (request) async => http.Response(
              File(
                request.url.path == '/feed'
                    ? 'test/fixtures/feed.json'
                    : 'test/fixtures/feed_details.json',
              ).readAsStringSync(),
              200,
              headers: {'content-type': 'application/json; charset=utf-8'},
            ),
          ),
          baseUrl: 'https://api.test',
        ),
      );
      await tester.runAsync(() async {
        await repository.getHome();
        await repository.getFeaturedProductDetails();
      });

      Future<void> scrollToEnd() async {
        final scrollable = find.byType(Scrollable).first;
        for (var i = 0; i < 6; i++) {
          await tester.drag(scrollable, const Offset(0, -500));
          await settle(tester);
          expect(tester.takeException(), isNull);
        }
      }

      await tester.pumpWidget(GemStoreApp(repository: repository));
      await settle(tester);
      expect(find.text('GemStore'), findsOneWidget);
      expect(find.text('Autumn Collection 2021'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await scrollToEnd();
      expect(find.text('Elegant Design'), findsOneWidget);

      await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
      await settle(tester);
      await tester.tap(find.byType(TextField));
      await settle(tester);
      await tester.enterText(find.byType(TextField), 'sportwear');
      await settle(tester);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Sportwear Set'));
      await settle(tester);
      expect(find.byType(ProductDetailsScreen), findsOneWidget);
      expect(find.text('\$ 80.00'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await scrollToEnd();
      expect(find.text('Kelly Rihanna'), findsOneWidget);
      expect(find.text('Rise Crop Hoodie'), findsOneWidget);
    });
  }
}
