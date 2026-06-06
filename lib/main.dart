// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'DerivedProvider/derived_provider_screen.dart';

// void main() {
//   runApp(ProviderScope(child: MaterialApp(home: DerivedProviderScreen())));
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/product_fetch_practice/screens/product_view.dart';

void main() {
  runApp(ProviderScope(child: ProductApp()));
}

class ProductApp extends StatelessWidget {
  const ProductApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ProductView());
  }
}


