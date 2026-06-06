import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/DerivedProvider/derived_provider.dart';

class DerivedProviderScreen extends ConsumerWidget {
  const DerivedProviderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sum = ref.watch(sumProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Deriverd Provider Example')),
      body: Center(
        child: Text(
          'Total : $sum',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final list = ref.read(numberProvider.notifier).state;
          ref.read(numberProvider.notifier).state = [...list, list.length + 1];
        },
        child: Icon(Icons.refresh),
      ),
    );
  }
}
