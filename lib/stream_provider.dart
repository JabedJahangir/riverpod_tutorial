import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final timerService = Provider((Ref ref) => FakeStream());

class FakeStream {
  Stream<int> tikerWithException() async* {
    for (int i = 0; i < 5; i++) {
      await Future.delayed(const Duration(seconds: 1));
      yield i;
    }
    throw Exception('Something went wrong. Please try again');
  }
}

final streamProvider = StreamProvider.autoDispose<int>((ref) {
  final service = ref.read(timerService);
  return service.tikerWithException();
});

class StreamProviderTutorial extends ConsumerWidget {
  const StreamProviderTutorial({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(streamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Live Time')),
      body: Center(
        child: async.when(
          skipLoadingOnReload: true,
          data: (v) => Text('Tick: $v', style: const TextStyle(fontSize: 24)),
          error: (e, _) => Column(      
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error: $e', style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => ref.refresh(streamProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
          loading: () => const CircularProgressIndicator(),
        ),
      ),
    );
  }
}
