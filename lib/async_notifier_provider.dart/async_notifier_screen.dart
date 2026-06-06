import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/async_notifier_provider.dart/async_notifier_class.dart';

class AsyncNotifierScreen extends ConsumerWidget {
  const AsyncNotifierScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncData = ref.watch(asyncGreetingProvider(5));
    final asyncDataRefresh = ref.read(asyncGreetingProvider(5).notifier);
    return Scaffold(
      appBar: AppBar(title: Text('AsyncNotifierScreen')),
      body: asyncData.when(
        data: (d) => Center(
          child: Text(
            d,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        error: (e, _) => Center(    
          child: Text(
            e.toString(),
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => asyncDataRefresh.refreshGreeting(),
        child: Icon(Icons.refresh),
      ),
    );
  }
}
