import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/video4.dart';

final asyncGreetingProvider = AsyncNotifierProvider<AsyncNotifierClass, String>(
  () => AsyncNotifierClass(),
);

class AsyncNotifierClass extends AsyncNotifier<String> {
  @override
  FutureOr<String> build() async {
    return await ref.read(fakeApiProvider).getGreeting();
  }

  Future<void> refreshGreeting() async {
    try {
      state = AsyncValue.loading();
      final value = await ref.read(fakeApiProvider).getGreeting();
      state = AsyncValue.data(value);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}
