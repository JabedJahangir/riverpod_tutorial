import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/product_fetch_practice/provider/product_provider.dart';

class ProductView extends ConsumerStatefulWidget {
  const ProductView({super.key});
  @override
  ConsumerState<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends ConsumerState<ProductView> {
  @override
  void initState() {
    super.initState();
    // Trigger the API request once the widget is inserted into the tree
    Future.microtask(() => ref.read(productProvider.notifier).getProduct());
  }

  @override
  Widget build(BuildContext context) {
    // Watch the state
    final productState = ref.watch(productProvider);
    return Scaffold(
      body: Builder(
        builder: (context) {
          // 1. Show loading indicator if loading
          if (productState.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          // 2. Show error if any
          if (productState.error != null) {
            return Center(child: Text('Error: ${productState.error}'));
          }
          final allProducts = productState.response;

          // 3. Show list of products
          return ListView.builder(
            itemCount: allProducts?.products.length ?? 0,
            itemBuilder: (context, index) {
              final product = allProducts?.products[index];
              final image =
                  product?.thumbnail ??
                  "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp";
              final title = product?.title ?? "No Title Found";
              final description =
                  product?.description ?? "No description Found";
              final price = product?.price ?? 0;
              return Container(
                padding: EdgeInsets.all(15),
                margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Image.network(
                      height: 100,
                      width: 80,
                      fit: BoxFit.contain,
                      image,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Price: $price',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
