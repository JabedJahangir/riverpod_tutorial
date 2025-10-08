import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final counterProvider = StateProvider((Ref ref) {
  return 0;
});

class StateProviderTutorial extends ConsumerWidget {
  const StateProviderTutorial({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print('Build method loaded');
    return Scaffold(
      appBar: AppBar(title: Text('State Provider Example')),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) {
            print('Consumer method loaded');
            final counter = ref.watch(counterProvider);
            return Text(counter.toString());
          },
        ),
      ),
      floatingActionButton: IconButton(
        onPressed: () {
          ref.read(counterProvider.notifier).state++;
        },
        icon: Icon(Icons.add),
      ),
    );
  }
}
