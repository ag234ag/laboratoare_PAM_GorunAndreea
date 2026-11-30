import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fashion_store/core/error/failure.dart';
import 'package:fashion_store/core/network/api_config.dart';
import 'package:fashion_store/features/store/data/models/home_model.dart';
import 'package:fashion_store/features/store/data/models/product_details_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

abstract interface class StoreRemoteDataSource {
  Future<HomeModel> fetchHome();

  Future<ProductDetailsModel> fetchFeaturedProduct();
}

class StoreRemoteDataSourceImpl implements StoreRemoteDataSource {
  StoreRemoteDataSourceImpl(
    this._client, {
    this.baseUrl = ApiConfig.baseUrl,
    this.timeout = ApiConfig.requestTimeout,
  });

  static const _headers = {'Accept': 'application/json'};

  final http.Client _client;
  final String baseUrl;
  final Duration timeout;

  @override
  Future<HomeModel> fetchHome() async {
    final body = await _get(ApiConfig.feedPath);
    return _parse(body, _decodeHome);
  }

  @override
  Future<ProductDetailsModel> fetchFeaturedProduct() async {
    final body = await _get(ApiConfig.feedDetailsPath);
    return _parse(body, _decodeProductDetails);
  }

  Future<String> _get(String path) async {
    final http.Response response;
    try {
      response = await _client
          .get(Uri.parse('$baseUrl$path'), headers: _headers)
          .timeout(timeout);
    } on TimeoutException {
      throw const NetworkFailure('The server took too long to respond.');
    } on SocketException {
      throw const NetworkFailure();
    } on http.ClientException {
      throw const NetworkFailure();
    }
    if (response.statusCode != 200) {
      throw ServerFailure(
        'Server error (${response.statusCode}).',
        statusCode: response.statusCode,
      );
    }
    return utf8.decode(response.bodyBytes);
  }

  Future<T> _parse<T>(String body, T Function(String) decoder) async {
    try {
      return await compute(decoder, body);
    } on Object {
      throw const ParsingFailure();
    }
  }
}

HomeModel _decodeHome(String body) =>
    HomeModel.fromJson(jsonDecode(body) as Map<String, dynamic>);

ProductDetailsModel _decodeProductDetails(String body) =>
    ProductDetailsResponse.fromJson(jsonDecode(body) as Map<String, dynamic>)
        .product;
