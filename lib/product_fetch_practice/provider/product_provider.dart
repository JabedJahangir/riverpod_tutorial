import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/product_fetch_practice/provider/product_model.dart';
import 'package:riverpod_tutorial/product_fetch_practice/repository/product_repo.dart';

// 1. Change the provider type to use ProductState
final productProvider = NotifierProvider<ProductProvider, ProductState>(
  ProductProvider.new,
);

class ProductProvider extends Notifier<ProductState> {
  final ProductRepo _productRepo = ProductRepo();

  // 2. Return the initial state in build()
  @override
  ProductState build() {
    return ProductState(isLoading: false);
  }

  Future<void> getProduct() async {
    // 3. Update state to trigger loading indicator in UI
    state = state.copyWith(isLoading: true, error: null);

    try {
      final products = await _productRepo.getProduct();
      // 4. Update state with data when done
      state = state.copyWith(isLoading: false, response: products);
    } catch (e) {
      // 5. Update state with error if it fails
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

class ProductState {
  final bool isLoading;
  final ProductResponse? response;
  final String? error;

  ProductState({
    required this.isLoading, 
    this.response, 
    this.error,
  });

  // A helper method to easily copy the state with updated values
  ProductState copyWith({
    bool? isLoading,
    ProductResponse? response,
    String? error,
  }) {
    return ProductState(
      isLoading: isLoading ?? this.isLoading,
      response: response ?? this.response,
      error: error ?? this.error,
    );
  }
}
