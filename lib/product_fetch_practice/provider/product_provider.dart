import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/product_fetch_practice/provider/product_model.dart';
import 'package:riverpod_tutorial/product_fetch_practice/repository/product_repo.dart';

final productProvider =
    AsyncNotifierProvider<ProductProvider, ProductResponse?>(
      ProductProvider.new,
    );

class ProductProvider extends AsyncNotifier<ProductResponse?> {
  final ProductRepo _productRepo = ProductRepo();
  @override
  FutureOr<ProductResponse?> build() async {
    return await _productRepo.getProduct();
  }
}
