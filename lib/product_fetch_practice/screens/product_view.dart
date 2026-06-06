import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:riverpod_tutorial/product_fetch_practice/provider/product_provider.dart';
import 'package:riverpod_tutorial/product_fetch_practice/provider/product_model.dart';

class ProductView extends ConsumerWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allProducts = ref.watch(productProvider);
    return Scaffold(
      body: allProducts.when(
        data: (allProducts) {
          final products = allProducts?.products ?? [];
          if (products.isEmpty) {
            return const Center(child: Text('No Products Found'));
          }
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductItem(product: products[index]);
            },
          );
        },
        error: (error, _) {
          return Center(child: Text(error.toString()));
        },
        loading: () {
          // Render a skeleton list with dummy products!
          return Skeletonizer(
            enabled: true,
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return const ProductItem(product: null);
              },
            ),
          );
        },
      ),
    );
  }
}

class ProductItem extends StatelessWidget {
  final Product? product;

  const ProductItem({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    final image =
        product?.thumbnail ??
        "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp";
    final title = product?.title ?? "Loading Product Title";
    final description =
        product?.description ??
        "Loading Product Description detail text goes here";
    final price = product?.price ?? 0;

    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Image.network(
            image,
            height: 100,
            width: 80,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 100,
              width: 80,
              child: Icon(Icons.image),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Price: $price',
                  style: const TextStyle(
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
  }
}
