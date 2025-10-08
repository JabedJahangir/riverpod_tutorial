import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/fake_services.dart';

final fakeApiProvider = Provider((_) => FakeServices());

final futureProvider = FutureProvider((Ref ref) {
  final service = ref.read(fakeApiProvider);
  return service.getGreeting();
});

class FutureProviderTutorial extends ConsumerWidget {
  const FutureProviderTutorial({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final future = ref.watch(futureProvider);
    return Scaffold(
      body: Center(
        child: future.when(
          skipLoadingOnRefresh: false,
          data: (data) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(data),
              ElevatedButton(
                onPressed: () => ref.refresh(futureProvider),
                child: Text('Retry'),
              ),
            ],
          ),
          error: (error, stackTrace) => Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(error.toString()),
              ElevatedButton(
                onPressed: () => ref.refresh(futureProvider),
                child: Text('Retry'),
              ),
            ],
          ),
          loading: () => CircularProgressIndicator(),
        ),
      ),
    );
  }
}
